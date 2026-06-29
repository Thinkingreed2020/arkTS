// 使用联合类型限制电影状态只能是三种值之一。
type MovieStatus = '想看' | '已看' | '喜欢'

// 使用 interface 描述一部电影的数据结构。
interface Movie {
  id: number
  title: string
  rating: number
  status: MovieStatus
  isFavorite: boolean
  note?: string
}

@Entry
@Component
struct Index {
  // 使用数组保存一组电影数据。
  private movies: Movie[] = [
    {
      id: 1,
      title: '星际穿越',
      rating: 9.4,
      status: '已看',
      isFavorite: true,
      note: '适合反复观看'
    },
    {
      id: 2,
      title: '寻梦环游记',
      rating: 9.1,
      status: '喜欢',
      isFavorite: true
    },
    {
      id: 3,
      title: '沙丘',
      rating: 8.2,
      status: '想看',
      isFavorite: false
    }
  ]

  // 根据评分返回推荐语。
  private getRatingText(rating: number): string {
    if (rating >= 9) {
      return '强烈推荐'
    }
    if (rating >= 8) {
      return '值得一看'
    }
    return '可以了解'
  }

  // 统计已收藏电影数量。
  private getFavoriteCount(): number {
    let count: number = 0

    for (let index: number = 0; index < this.movies.length; index++) {
      if (this.movies[index].isFavorite) {
        count += 1
      }
    }

    return count
  }

  build() {
    Column() {
      Text('电影数据列表')
        .fontSize(28)
        .fontWeight(FontWeight.Bold)
        .fontColor('#182431')

      Text(`共 ${this.movies.length} 部电影，已收藏 ${this.getFavoriteCount()} 部`)
        .fontSize(15)
        .fontColor('#666666')
        .margin({ top: 8, bottom: 20 })

      ForEach(this.movies, (movie: Movie) => {
        Column() {
          Row() {
            Text(movie.title)
              .fontSize(20)
              .fontWeight(FontWeight.Medium)
              .fontColor('#182431')
              .layoutWeight(1)

            Text(movie.isFavorite ? '已收藏' : '未收藏')
              .fontSize(13)
              .fontColor(movie.isFavorite ? '#0A59F7' : '#999999')
          }
          .width('100%')

          Text(`评分：${movie.rating} - ${this.getRatingText(movie.rating)}`)
            .fontSize(14)
            .fontColor('#666666')
            .margin({ top: 8 })

          Text(`状态：${movie.status}`)
            .fontSize(14)
            .fontColor('#666666')
            .margin({ top: 4 })

          if (movie.note !== undefined) {
            Text(`备注：${movie.note}`)
              .fontSize(14)
              .fontColor('#666666')
              .margin({ top: 4 })
          }
        }
        .width('100%')
        .padding(16)
        .margin({ bottom: 12 })
        .backgroundColor('#F7F8FA')
        .borderRadius(8)
      }, (movie: Movie) => movie.id.toString())
    }
    .width('100%')
    .height('100%')
    .padding(24)
  }
}