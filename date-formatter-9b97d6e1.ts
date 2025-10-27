import { Pipe, PipeTransform } from '@angular/core';

@Pipe({
  name: 'dateFormat'
})
export class DateFormatPipe implements PipeTransform {
  transform(value: Date | string | number | null | undefined, format: string = 'yyyy-MM-dd'): string {
    if (value === null || value === undefined) {
      return '';
    }

    let date: Date;

    // 处理不同的输入类型
    if (typeof value === 'string') {
      date = new Date(value);
    } else if (typeof value === 'number') {
      // 假设是时间戳
      date = new Date(value);
    } else {
      date = value as Date;
    }

    // 验证日期是否有效
    if (isNaN(date.getTime())) {
      return 'Invalid Date';
    }

    // 根据格式参数格式化日期
    const year = date.getFullYear();
    const month = date.getMonth() + 1;
    const day = date.getDate();
    const hours = date.getHours();
    const minutes = date.getMinutes();
    const seconds = date.getSeconds();

    // 支持的格式选项
    const formatOptions: { [key: string]: string } = {
      'yyyy': year.toString(),
      'MM': month.toString().padStart(2, '0'),
      'dd': day.toString().padStart(2, '0'),
      'HH': hours.toString().padStart(2, '0'),
      'mm': minutes.toString().padStart(2, '0'),
      'ss': seconds.toString().padStart(2, '0'),
      'HH:mm': `${hours.toString().padStart(2, '0')}:${minutes.toString().padStart(2, '0')}`,
      'yyyy-MM-dd': `${year}-${month.toString().padStart(2, '0')}-${day.toString().padStart(2, '0')}`,
      'dd/MM/yyyy': `${day.toString().padStart(2, '0')}/${month.toString().padStart(2, '0')}/${year}`,
      'MM/dd/yyyy': `${month.toString().padStart(2, '0')}/${day.toString().padStart(2, '0')}/${year}`,
      'yyyy年MM月dd日': `${year}年${month.toString().padStart(2, '0')}月${day.toString().padStart(2, '0')}日`,
    };

    // 如果格式是预定义的选项之一，直接返回
    if (formatOptions[format]) {
      return formatOptions[format];
    }

    // 否则，执行格式替换
    let formattedDate = format;
    formattedDate = formattedDate.replace('yyyy', year.toString());
    formattedDate = formattedDate.replace('MM', month.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace('dd', day.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace('HH', hours.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace('mm', minutes.toString().padStart(2, '0'));
    formattedDate = formattedDate.replace('ss', seconds.toString().padStart(2, '0'));

    return formattedDate;
  }
}