import DkLaw.Basic

namespace DkLaw.D.B20070155305
open DkLaw

def law : Law :=
  ⟨"B20070155305", "/eli/lta/2007/1553", "BEKH",
   "Bekendtgørelse om henstand med udbetaling af livsarvingers arv", "Arvehenstandsbekendtgørelsen",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node .leaf "14" ⟨"active", 3, []⟩ .leaf) "15" ⟨"active", 2, []⟩ (.node .leaf "16" ⟨"active", 1, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 1⟩, ⟨"§ 7, stk. 1", "6", 0⟩, ⟨"§ 7, stk. 2", "9", 0⟩, ⟨"§ 13, stk. 1", "5", 0⟩, ⟨"§ 13, stk. 1", "9", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "6", 0⟩, ⟨"§ 14, stk. 2", "7", 1⟩, ⟨"§ 14, stk. 2", "7", 2⟩, ⟨"§ 14, stk. 2", "8", 0⟩, ⟨"§ 15, stk. 1", "14", 2⟩, ⟨"§ 15, stk. 2", "15", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20070155305
