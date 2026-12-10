import DkLaw.Basic

namespace DkLaw.D.B19980004105
open DkLaw

def law : Law :=
  ⟨"B19980004105", "/eli/lta/1998/41", "BEKH",
   "Bekendtgørelse om personel i redningsberedskabet", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 1, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)))) "23" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "25" ⟨"active", 2, []⟩ (.node .leaf "26" ⟨"active", 1, []⟩ .leaf)) "27" ⟨"active", 2, []⟩ (.node (.node .leaf "28" ⟨"active", 1, []⟩ .leaf) "29" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8", "7", 0⟩, ⟨"§ 9", "8", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 13, stk. 1", "2", 0⟩, ⟨"§ 13, stk. 1", "11", 1⟩, ⟨"§ 13, stk. 1", "11", 3⟩, ⟨"§ 13, stk. 2", "11", 2⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15", "4", 1⟩, ⟨"§ 15", "12", 0⟩, ⟨"§ 16", "14", 0⟩, ⟨"§ 17", "4", 1⟩, ⟨"§ 18, stk. 1", "1", 0⟩, ⟨"§ 18, stk. 1", "19", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 19, stk. 3", "19", 1⟩, ⟨"§ 20, stk. 1", "4", 1⟩, ⟨"§ 23, stk. 3", "20", 2⟩, ⟨"§ 23, stk. 3", "23", 1⟩, ⟨"§ 23, stk. 3", "23", 2⟩, ⟨"§ 24, stk. 3", "20", 2⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 24, stk. 3", "24", 2⟩, ⟨"§ 27, stk. 1", "20", 0⟩, ⟨"§ 27, stk. 1", "25", 0⟩, ⟨"§ 27, stk. 2", "26", 0⟩, ⟨"§ 28", "21", 0⟩, ⟨"§ 28", "22", 0⟩, ⟨"§ 29, stk. 1", "21", 0⟩, ⟨"§ 29, stk. 1", "22", 0⟩, ⟨"§ 29, stk. 1", "26", 0⟩, ⟨"§ 29, stk. 2", "23", 1⟩, ⟨"§ 29, stk. 2", "23", 2⟩, ⟨"§ 29, stk. 2", "24", 1⟩, ⟨"§ 29, stk. 2", "24", 2⟩, ⟨"§ 29, stk. 2", "25", 0⟩, ⟨"§ 29, stk. 3", "29", 1⟩, ⟨"§ 29, stk. 3", "29", 2⟩, ⟨"§ 29, stk. 4", "19", 1⟩, ⟨"§ 29, stk. 4", "19", 2⟩, ⟨"§ 29, stk. 4", "29", 1⟩, ⟨"§ 29, stk. 4", "29", 2⟩, ⟨"§ 29, stk. 4", "29", 3⟩, ⟨"§ 29, stk. 5", "2", 0⟩, ⟨"§ 29, stk. 5", "11", 1⟩, ⟨"§ 29, stk. 5", "11", 3⟩, ⟨"§ 29, stk. 6", "11", 2⟩, ⟨"§ 29, stk. 6", "19", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B19980004105
