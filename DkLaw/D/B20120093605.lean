import DkLaw.Basic

namespace DkLaw.D.B20120093605
open DkLaw

def law : Law :=
  ⟨"B20120093605", "/eli/lta/2012/936", "BEKH",
   "Bekendtgørelse om mæglings- og klageinstitutionen for ansvarlig virksomhedsadfærd", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 4, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 7, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 4, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 1", "1", 4⟩, ⟨"§ 1, stk. 1", "1", 3⟩, ⟨"§ 4, stk. 4", "4", 2⟩, ⟨"§ 8, stk. 4", "13", 0⟩, ⟨"§ 8, stk. 4", "14", 4⟩, ⟨"§ 11, stk. 1", "10", 0⟩, ⟨"§ 11, stk. 4", "11", 3⟩, ⟨"§ 12, stk. 1", "11", 3⟩, ⟨"§ 12, stk. 1", "11", 4⟩, ⟨"§ 12, stk. 3", "13", 0⟩, ⟨"§ 12, stk. 3", "14", 0⟩, ⟨"§ 12, stk. 4", "17", 0⟩, ⟨"§ 13, stk. 1", "12", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120093605
