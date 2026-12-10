import DkLaw.Basic

namespace DkLaw.D.B20130139405
open DkLaw

def law : Law :=
  ⟨"B20130139405", "/eli/lta/2013/1394", "BEKH",
   "Bekendtgørelse om dykkermateriel", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 4, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 1, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 6, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 2, []⟩ .leaf) "29" ⟨"active", 4, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 4, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6, stk. 4", "6", 1⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 7, stk. 4", "7", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 2", "14", 1⟩, ⟨"§ 15", "13", 0⟩, ⟨"§ 15", "14", 0⟩, ⟨"§ 20, stk. 2", "8", 0⟩, ⟨"§ 20, stk. 3", "8", 0⟩, ⟨"§ 22", "20", 0⟩, ⟨"§ 24, stk. 1", "13", 0⟩, ⟨"§ 24, stk. 1", "16", 0⟩, ⟨"§ 24, stk. 2", "8", 0⟩, ⟨"§ 24, stk. 2", "9", 0⟩, ⟨"§ 24, stk. 2", "10", 0⟩, ⟨"§ 24, stk. 2", "11", 0⟩, ⟨"§ 24, stk. 2", "16", 0⟩, ⟨"§ 24, stk. 3", "5", 0⟩, ⟨"§ 24, stk. 3", "12", 0⟩, ⟨"§ 24, stk. 3", "20", 0⟩, ⟨"§ 25, stk. 1", "24", 1⟩, ⟨"§ 25, stk. 2", "24", 2⟩, ⟨"§ 25, stk. 4", "23", 0⟩, ⟨"§ 25, stk. 4", "23", 2⟩, ⟨"§ 28, stk. 2", "5", 0⟩, ⟨"§ 28, stk. 2", "15", 0⟩, ⟨"§ 29, stk. 1", "5", 0⟩, ⟨"§ 29, stk. 1", "14", 0⟩, ⟨"§ 29, stk. 1", "16", 0⟩, ⟨"§ 29, stk. 1", "24", 0⟩, ⟨"§ 29, stk. 1", "25", 2⟩, ⟨"§ 29, stk. 1", "25", 4⟩, ⟨"§ 29, stk. 1", "25", 5⟩, ⟨"§ 29, stk. 1", "26", 0⟩, ⟨"§ 29, stk. 1", "28", 0⟩, ⟨"§ 29, stk. 1", "15", 0⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 30, stk. 4", "30", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130139405
