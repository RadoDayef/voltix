class AppConstants {
  AppConstants._();

  static const String name = "V O L T I X";
  static const String slogan = "Explore. Simulate. Engineer.";

  static const List<List<String>> betaFormulas = [
    ['Definition', r'B(m, n)=\frac{\Gamma(m)\Gamma(n)}{\Gamma(m+n)}'],
    ['Symmetry', r'B(m, n)=B(n, m)'],
  ];

  static const List<List<String>> gammaFormulas = [
    ["Special", r'\Gamma\left(\frac{1}{2}\right)=\sqrt{\pi}'],
    ["Factorial", r'\Gamma(n)=(n-1)!'],
    ["Recurrence", r'\Gamma(n+1)=n\Gamma(n)'],
    ["Reflection", r'\Gamma(n)\Gamma(1-n)=\frac{\pi}{\sin(\pi n)}'],
    ["Duplication", r'\Gamma(n)\Gamma\left(n+\frac{1}{2}\right)=2^{1-2n}\sqrt{\pi}\,\Gamma(2n)'],
  ];

  static const List<String> betaDefinitions = [
    r'B(m, n)=\int_0^1 x^{m-1}(1-x)^{n-1}\,dx',
    r'B(m,n)=\int_0^\infty \frac{x^{m-1}}{(1+x)^{m+n}}\,dx',
    r'a^{m+n-1}B(m,n)=\int_0^a x^{m-1}(a-x)^{n-1}\,dx',
    r'\frac{1}{2} B(m,n)=\int_0^{\pi/2}\sin^{2m-1}\theta\cos^{2n-1}\theta\,d\theta',
  ];
}
