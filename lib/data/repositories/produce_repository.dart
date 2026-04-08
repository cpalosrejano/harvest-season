import 'package:harvest/data/datasources/local/produce_local_datasource.dart';
import 'package:harvest/data/datasources/remote/produce_remote_datasource.dart';
import 'package:harvest/domain/models/app_error.dart';
import 'package:harvest/domain/models/produce.dart';
import 'package:harvest/domain/models/produce_type.dart';
import 'package:harvest/domain/models/result.dart';
import 'package:harvest/utils/string_utils.dart';

class ProduceRepository {
  final ProduceRemoteDataSource remoteDataSource;
  final ProduceLocalDataSource localDataSource;

  // all produces cached in memory
  List<Produce> _memoryCache = [];

  ProduceRepository({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  
  /// This method syncs data between remote and local sources.
  /// It first checks the version of the data in both sources.
  /// If the remote version is newer, it fetches the data from the remote source
  /// and updates the local source accordingly.
  /// Finally, it loads the cached data from the local source into memory.
  Future<Result<void>> syncData() async {
    try {
      final localVersion = await localDataSource.getLocalVersion();
      final remoteVersion = await remoteDataSource.getDataVersion();
      if (remoteVersion > localVersion) {
        final remoteDtos = await remoteDataSource.fetchAllProduce();
        await localDataSource.saveProduceData(remoteDtos, remoteVersion);
      }
      await _loadMemoryCache();
      return Success(null);
      
    } catch (e) {
      await _loadMemoryCache();
      return Failure(AppError.synchronizating, debugMessage: 'Error during data synchronization');
    }
  }

  Future<void> _loadMemoryCache() async {
  try {
    final cachedDtos = await localDataSource.getCachedProduce();
    _memoryCache = cachedDtos?.map((dto) => dto.toDomain()).toList() ?? [];
  } catch (_) {
    _memoryCache = []; // Si hasta la caché falla, aseguramos lista vacía para no romper la UI
  }
}

  /// Returns all produces from memory cache given a month filter.
  Result<List<Produce>> filterProduceByMonth(int month) {

    try {
      List<Produce> items = _memoryCache.where((produce) => produce.harvestMonths.contains(month)).toList();
      return Success(items);
    } catch (e) {
      return Failure(AppError.filteringByMonth, debugMessage: 'Error filtering produces by month');
    }
  }

  /// Returns all produces from memory cache given a text filter.
  Result<List<Produce>> filterProduceByText(String text, {List<ProduceType>? categories}) {
    try {
      if (text.isEmpty) {
        return Success(_memoryCache);
      } else {
        List<Produce> items = _memoryCache.where((produce) {
          final nameMatches = normalize(produce.name).contains(normalize(text));
          final categoryMatches = categories?.contains(produce.type) ?? false;
          return nameMatches || categoryMatches;
        }).toList();
        return Success(items);
      }

    } catch (e) {
      return Failure(AppError.filteringByText, debugMessage: 'Error filtering produces by text');  
    }

  }
}