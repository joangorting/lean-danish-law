import DkLaw.Basic

namespace DkLaw.D.B20170084405
open DkLaw

def law : Law :=
  ⟨"B20170084405", "/eli/lta/2017/844", "BEKH",
   "Bekendtgørelse om miljøregulering af visse aktiviteter", "Miljøaktivitetsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf))) "20" ⟨"active", 5, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 1, []⟩ (.node .leaf "23" ⟨"active", 1, []⟩ .leaf)) "24" ⟨"active", 3, []⟩ (.node (.node .leaf "25" ⟨"active", 5, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "20", 2⟩, ⟨"§ 2, stk. 2", "2", 1⟩, ⟨"§ 3, stk. 1", "2", 1⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "4", 0⟩, ⟨"§ 3, stk. 3", "21", 0⟩, ⟨"§ 3, stk. 3", "23", 0⟩, ⟨"§ 3, stk. 3", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 3", "3", 4⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 4", "2", 1⟩, ⟨"§ 4", "3", 2⟩, ⟨"§ 4", "3", 4⟩, ⟨"§ 5", "2", 1⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 20, stk. 1", "8", 2⟩, ⟨"§ 20, stk. 2", "2", 1⟩, ⟨"§ 20, stk. 3", "20", 1⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 5", "20", 1⟩, ⟨"§ 20, stk. 5", "20", 2⟩, ⟨"§ 21, stk. 1", "23", 0⟩, ⟨"§ 21, stk. 2", "20", 0⟩, ⟨"§ 21, stk. 2", "23", 0⟩, ⟨"§ 22", "23", 0⟩, ⟨"§ 23", "21", 0⟩, ⟨"§ 23", "22", 0⟩, ⟨"§ 24, stk. 1", "2", 1⟩, ⟨"§ 24, stk. 1", "3", 1⟩, ⟨"§ 24, stk. 1", "3", 2⟩, ⟨"§ 24, stk. 1", "6", 1⟩, ⟨"§ 24, stk. 1", "8", 1⟩, ⟨"§ 24, stk. 1", "8", 2⟩, ⟨"§ 24, stk. 1", "9", 0⟩, ⟨"§ 24, stk. 1", "13", 1⟩, ⟨"§ 24, stk. 1", "14", 0⟩, ⟨"§ 24, stk. 1", "8", 3⟩, ⟨"§ 24, stk. 1", "4", 0⟩, ⟨"§ 24, stk. 1", "3", 4⟩, ⟨"§ 24, stk. 1", "10", 1⟩, ⟨"§ 24, stk. 1", "10", 2⟩, ⟨"§ 24, stk. 1", "12", 0⟩, ⟨"§ 24, stk. 1", "13", 2⟩, ⟨"§ 24, stk. 1", "15", 0⟩, ⟨"§ 24, stk. 1", "16", 0⟩, ⟨"§ 24, stk. 1", "17", 2⟩, ⟨"§ 24, stk. 1", "18", 0⟩, ⟨"§ 24, stk. 1", "19", 1⟩, ⟨"§ 24, stk. 1", "19", 2⟩, ⟨"§ 24, stk. 2", "18", 0⟩, ⟨"§ 24, stk. 2", "19", 1⟩, ⟨"§ 24, stk. 2", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170084405
