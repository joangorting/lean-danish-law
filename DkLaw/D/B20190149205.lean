import DkLaw.Basic

namespace DkLaw.D.B20190149205
open DkLaw

def law : Law :=
  ⟨"B20190149205", "/eli/lta/2019/1492", "BEKH",
   "Bekendtgørelse om overvågning og registrering af Infektiøs pankreasnekrose (IPN) og Bakteriel nyresyge (BKD)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node (.node .leaf "18" ⟨"active", 1, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4", "7", 0⟩, ⟨"§ 4", "9", 0⟩, ⟨"§ 5", "8", 0⟩, ⟨"§ 5", "10", 0⟩, ⟨"§ 7, stk. 1", "9", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "10", 0⟩, ⟨"§ 8, stk. 3", "8", 1⟩, ⟨"§ 13, stk. 1", "14", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 13, stk. 3", "13", 1⟩, ⟨"§ 14, stk. 2", "13", 0⟩, ⟨"§ 15, stk. 1", "13", 0⟩, ⟨"§ 16", "13", 0⟩, ⟨"§ 18", "13", 0⟩, ⟨"§ 19", "4", 0⟩, ⟨"§ 19", "7", 0⟩, ⟨"§ 19", "8", 1⟩, ⟨"§ 19", "8", 2⟩, ⟨"§ 22, stk. 1", "9", 0⟩, ⟨"§ 22, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20190149205
