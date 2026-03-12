// import 'dart:io';

// void main(List<String> arguments) {

// List<String> d1 =["d","a"];
// List<dynamic> d3 =["d","a",1,3];

// List<int?> g=List.filled(5, null);
// print(g);

// List<int?> g1=List.generate(3,(int x) => x*x );
// print(g1);

// const List<int> f=[1,3,4];
// final a1=[3,4];

// List<int?> d =[1,4,6];
// print(d[0]);
// print(d[2]);

// print(d.first);
// print(d.last);

// print(d.length);
// print(d.isEmpty);
// print(d.isNotEmpty);
// print(d.reversed);
// print(d.single);

// d.add(4);
// d.addAll([2,4,5]);
// print(d);


// print(d.remove(1));
// print(d);

// d.insert(1,10);
// print(d);

// d.removeAt(1);
// print(d);

// d.removeRange(1, 4);
// print(d);


// List<int> e =[1,4,6,5,8];
// e.removeWhere((item) => item %2==0);
// print(e);

// e.clear();
// print(e);

// List<int> e1 =[1,4,6,5,8];
// e1[3]=6;
// print(e1);

// e1.fillRange(1,3, 0);
// print(e1);

// e1.fillRange(1,3, 0);
// print(e1);

// List<int> e2=[1,4,6,5,8];
// print(e2.contains(-1));

// Set<int> t=(7,8,...d3,7,8,...d1);
// print(t);

// Set<int>? c;
// c=null;


// Set<String> a=("fffsdfd")
// print(a);

// }

// import 'dart:collection';
// 
void main(){
//   for(int i =1;i<=5;i++){
//     print(i);
//   }
  
//   for(int i=5;i>=1;i--){
//     print(i);
//   }

//   for(int i=2;i<=20; i+=2){
//     print(i);
//   }
//     for(int i=1;i<=5;i++){
//       for(int j=1;j<=5;j++){
//         int a=i*j;
//         print("$i * $j = $a");
//       }
//     }
//     int sum=0;

//     for(int i=1;i<=5;sum+=i,i++);
//     print(sum);

//     List<int> a=[1,2,3,4];
//     for(var i in a){
//       print(i);
//     }

//     for(int i=1;i<=a.length;i++){
//   x    print(i);

//     }

//     String dart="Dart";
//     for(var str in dart.split("")){
//       print(str);

//     }

//     for(var g in dart.runes){
//       print(String.fromCharCode(g));

//     }

//     List<String> str=["яблоко","ананас","арбуз"];
//     for(var s in str.asMap().entries){
//       print("${s.key},${s.value}");

//     }
//     Set<String> set={"яблоко","ананас","арбуз"};
//     Map<String,int> map={};
//     for(var a in set){
//       map[a]=a.length;

//     }

//     int o=1;
//     do{
//       print(o);
//       o++;
//     }while(o<=5);

//     List<int> list=[1,2,3];
//     list.forEach(print);

//     list.forEach((a){
//       print(a*2);
//     });

//     List<String> names=["Катя","Мирослава","Андрюха"];
//     names.forEach((name)=>print("Привет $name !"));

//     for(var l in list){
//       if(l==2){
//         break;
//       }
//       print(l);
//     }
    
//     Сумма числел от 1 до 10
//     int sum1=0;
//     for(int i=1;i<=10;i++){
//       sum1+=i;
//     }
//     print(sum1);

Map<int,String> map1={1:"Anna", 2:"Петр"};
  print(map1);

  map1[3]="Даша";
  print(map1);
 
  map1.addAll({4:"fdgfsdf", 5:"erffdf"});
  print(map1);

  print(map1.remove(4));
  print(map1);

  map1.removeWhere((key,value)=>value.startsWith("A"));
  print(map1);

  map1.removeWhere((key,value)=>value.startsWith("Даша"));
  print(map1);



}