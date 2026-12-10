import DkLaw.Basic

namespace DkLaw.D.B20120101005
open DkLaw

def law : Law :=
  ⟨"B20120101005", "/eli/lta/2012/1010", "BEKH",
   "Bekendtgørelse om ajourføring af Bygnings- og Boligregistret (BBR)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ .leaf)) "15" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 2, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 3, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 3, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node .leaf "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 3, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "2", 2⟩, ⟨"§ 17, stk. 1", "14", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 17, stk. 2", "14", 0⟩, ⟨"§ 17, stk. 2", "16", 0⟩, ⟨"§ 18, stk. 1", "7", 3⟩, ⟨"§ 18, stk. 1", "7", 4⟩, ⟨"§ 18, stk. 1", "8", 2⟩, ⟨"§ 18, stk. 1", "9", 5⟩, ⟨"§ 18, stk. 1", "10", 2⟩, ⟨"§ 18, stk. 1", "12", 3⟩, ⟨"§ 18, stk. 1", "13", 2⟩, ⟨"§ 19, stk. 2", "20", 0⟩, ⟨"§ 20, stk. 2", "23", 0⟩, ⟨"§ 21, stk. 1", "19", 0⟩, ⟨"§ 21, stk. 3", "23", 0⟩, ⟨"§ 22, stk. 3", "17", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 1", "14", 0⟩, ⟨"§ 25, stk. 1", "17", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 1", "§ 2, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20120101005
