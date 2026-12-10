import DkLaw.Basic

namespace DkLaw.D.B20110031805
open DkLaw

def law : Law :=
  ⟨"B20110031805", "/eli/lta/2011/318", "BEKH",
   "Bekendtgørelse om forretningsorden for bestyrelsen for Energiteknologisk Udviklings- og Demonstrationsprogram og Green Labs DK-programmet", "",
   (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs : List IntParaRef := []
theorem int_refs_verified : checkIntParaRefs law intRefs = [] := by decide +kernel
end DkLaw.D.B20110031805
