import DkLaw.Basic

namespace DkLaw.D.A20170010129
open DkLaw

def law : Law :=
  ⟨"A20170010129", "/eli/lta/2017/101", "LBKH",
   "Bekendtgørelse af lov om Miljøteknologisk Udviklings- og Demonstrationsprogram", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 9, []⟩ .leaf))) "2" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 6, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 1", "12", 0⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 6, stk. 1", "3", 3⟩, ⟨"§ 6, stk. 1", "22", 3⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 12, stk. 1", "3", 3⟩, ⟨"§ 12, stk. 1", "22", 4⟩, ⟨"§ 12, stk. 1", "1", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 4", "18", 0⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 3⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "13", 0⟩, ⟨"§ 19, stk. 2", "7", 0⟩, ⟨"§ 19, stk. 2", "9", 0⟩, ⟨"§ 19, stk. 2", "13", 1⟩, ⟨"§ 19, stk. 2", "13", 2⟩, ⟨"§ 19, stk. 3", "19", 2⟩, ⟨"§ 19, stk. 6", "19", 4⟩, ⟨"§ 19, stk. 9", "19", 2⟩, ⟨"§ 21, stk. 1", "15", 0⟩, ⟨"§ 21, stk. 1", "17", 0⟩, ⟨"§ 21, stk. 2", "10", 0⟩, ⟨"§ 21, stk. 2", "17", 5⟩, ⟨"§ 22, stk. 2", "3", 1⟩, ⟨"§ 22, stk. 2", "3", 2⟩, ⟨"§ 22, stk. 2", "3", 3⟩, ⟨"§ 22, stk. 2", "19", 0⟩, ⟨"§ 22, stk. 4", "12", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170010129
