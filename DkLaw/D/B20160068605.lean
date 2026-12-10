import DkLaw.Basic

namespace DkLaw.D.B20160068605
open DkLaw

def law : Law :=
  ⟨"B20160068605", "/eli/lta/2016/686", "BEKH",
   "Bekendtgørelse om Radio- og tv-nævnets udbud af tilladelse til distribution af digital radio i DAB-blok 1", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 8, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 3, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 1, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 1, []⟩ (.node .leaf "18" ⟨"active", 2, []⟩ .leaf)) "19" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf))) "21" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "22" ⟨"active", 1, []⟩ .leaf) "23" ⟨"active", 7, []⟩ (.node .leaf "24" ⟨"active", 2, []⟩ .leaf)) "25" ⟨"active", 6, []⟩ (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "12", 3⟩, ⟨"§ 5", "1", 0⟩, ⟨"§ 11, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 2", "18", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "4", 1⟩, ⟨"§ 15", "1", 2⟩, ⟨"§ 15", "1", 3⟩, ⟨"§ 15", "1", 4⟩, ⟨"§ 16, stk. 1", "26", 2⟩, ⟨"§ 16, stk. 2", "21", 0⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 19, stk. 2", "18", 0⟩, ⟨"§ 20", "21", 0⟩, ⟨"§ 20", "19", 2⟩, ⟨"§ 20", "19", 3⟩, ⟨"§ 21, stk. 1", "4", 1⟩, ⟨"§ 21, stk. 1", "5", 0⟩, ⟨"§ 21, stk. 1", "15", 1⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 22", "21", 0⟩, ⟨"§ 23, stk. 5", "15", 1⟩, ⟨"§ 23, stk. 6", "21", 1⟩, ⟨"§ 23, stk. 7", "23", 1⟩, ⟨"§ 23, stk. 7", "23", 2⟩, ⟨"§ 23, stk. 7", "23", 3⟩, ⟨"§ 23, stk. 7", "23", 4⟩, ⟨"§ 23, stk. 7", "23", 5⟩, ⟨"§ 24, stk. 1", "21", 0⟩, ⟨"§ 24, stk. 2", "24", 1⟩, ⟨"§ 25, stk. 2", "23", 3⟩, ⟨"§ 26, stk. 1", "16", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20160068605
