import DkLaw.Basic

namespace DkLaw.D.B20120013305
open DkLaw

def law : Law :=
  ⟨"B20120013305", "/eli/lta/2012/133", "BEKH",
   "Bekendtgørelse om reservation af råstoffer i områder i Nordsøen", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20120013305
