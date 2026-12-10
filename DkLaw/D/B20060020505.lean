import DkLaw.Basic

namespace DkLaw.D.B20060020505
open DkLaw

def law : Law :=
  ⟨"B20060020505", "/eli/lta/2006/205", "BEKH",
   "Bekendtgørelse for Færøerne om prospekter for værdipapirer, der optages til notering eller handel på et reguleret marked, og ved første offentlige udbud af værdipapirer over 2.500.000 euro", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060020505
