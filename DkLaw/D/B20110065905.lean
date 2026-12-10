import DkLaw.Basic

namespace DkLaw.D.B20110065905
open DkLaw

def law : Law :=
  ⟨"B20110065905", "/eli/lta/2011/659", "BEKH",
   "Bekendtgørelse om styrelse af Det Kongelige Danske Kunstakademis Skoler for Arkitektur, Design og Konservering og Arkitektskolen Aarhus", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 11, []⟩ (.node .leaf "11" ⟨"active", 8, []⟩ .leaf)) "12" ⟨"active", 6, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 8, []⟩ (.node .leaf "2" ⟨"active", 6, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 10, []⟩ (.node .leaf "6" ⟨"active", 10, []⟩ .leaf)) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 7", "5", 2⟩, ⟨"§ 6, stk. 7", "6", 2⟩, ⟨"§ 7, stk. 1", "1", 6⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20110065905
