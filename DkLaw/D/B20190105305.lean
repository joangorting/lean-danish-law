import DkLaw.Basic

namespace DkLaw.D.B20190105305
open DkLaw

def law : Law :=
  ⟨"B20190105305", "/eli/lta/2019/1053", "BEKH",
   "Bekendtgørelse om investeringspulje til mindre, regionale danske flyvepladser", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "3" ⟨"active", 3, []⟩ .leaf) "4" ⟨"active", 5, []⟩ .leaf)) "5" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 6, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 6, stk. 5", "7", 0⟩, ⟨"§ 6, stk. 5", "6", 6⟩, ⟨"§ 6, stk. 6", "6", 5⟩, ⟨"§ 7", "6", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190105305
