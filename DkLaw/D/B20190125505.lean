import DkLaw.Basic

namespace DkLaw.D.B20190125505
open DkLaw

def law : Law :=
  ⟨"B20190125505", "/eli/lta/2019/1255", "BEKH",
   "Bekendtgørelse om indsendelse af oplysninger om indvinding (produktion) af kulbrinter fra Danmarks undergrund", "Produktionsoplysningsbekendtgørelsen",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 5, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 3, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 9, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "8", 0⟩, ⟨"§ 5, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 10, stk. 2", "10", 3⟩, ⟨"§ 11, stk. 2", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190125505
