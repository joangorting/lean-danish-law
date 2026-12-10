import DkLaw.Basic

namespace DkLaw.D.B20060018005
open DkLaw

def law : Law :=
  ⟨"B20060018005", "/eli/lta/2006/180", "BEKH",
   "Bekendtgørelse for Færøerne om prospekter ved første offentlige udbud mellem 100.000 euro og 2.500.000 euro af visse værdipapirer", "",
   .leaf⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20060018005
