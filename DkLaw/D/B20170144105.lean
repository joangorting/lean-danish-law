import DkLaw.Basic

namespace DkLaw.D.B20170144105
open DkLaw

def law : Law :=
  ⟨"B20170144105", "/eli/lta/2017/1441", "BEKH",
   "Bekendtgørelse om udbud af jordbaserede digitale tv-sendemuligheder", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 2, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 5, []⟩ .leaf)) "15" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 3, []⟩ (.node (.node .leaf "19" ⟨"active", 5, []⟩ .leaf) "2" ⟨"active", 5, []⟩ .leaf))) "20" ⟨"active", 7, []⟩ (.node (.node (.node (.node .leaf "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 4, []⟩ .leaf) "23" ⟨"active", 2, []⟩ (.node (.node .leaf "24" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 7, []⟩ .leaf)) "4" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 3, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 2", "18", 0⟩, ⟨"§ 3, stk. 1", "1", 1⟩, ⟨"§ 3, stk. 3", "1", 0⟩, ⟨"§ 3, stk. 6", "3", 5⟩, ⟨"§ 3, stk. 7", "4", 0⟩, ⟨"§ 3, stk. 7", "7", 0⟩, ⟨"§ 3, stk. 7", "1", 2⟩, ⟨"§ 3, stk. 7", "3", 5⟩, ⟨"§ 6, stk. 3", "6", 1⟩, ⟨"§ 6, stk. 3", "6", 2⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 8, stk. 2", "16", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 11", "7", 1⟩, ⟨"§ 14, stk. 1", "23", 2⟩, ⟨"§ 14, stk. 2", "3", 6⟩, ⟨"§ 14, stk. 4", "23", 2⟩, ⟨"§ 14, stk. 4", "14", 2⟩, ⟨"§ 14, stk. 4", "14", 3⟩, ⟨"§ 14, stk. 5", "18", 0⟩, ⟨"§ 15", "20", 0⟩, ⟨"§ 17, stk. 1", "16", 0⟩, ⟨"§ 18, stk. 1", "9", 0⟩, ⟨"§ 18, stk. 1", "10", 0⟩, ⟨"§ 18, stk. 1", "13", 0⟩, ⟨"§ 18, stk. 2", "13", 0⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 18, stk. 3", "17", 1⟩, ⟨"§ 19, stk. 1", "18", 0⟩, ⟨"§ 20, stk. 2", "3", 0⟩, ⟨"§ 20, stk. 2", "7", 0⟩, ⟨"§ 20, stk. 2", "12", 0⟩, ⟨"§ 20, stk. 2", "20", 6⟩, ⟨"§ 20, stk. 3", "20", 2⟩, ⟨"§ 20, stk. 4", "18", 3⟩, ⟨"§ 20, stk. 5", "20", 4⟩, ⟨"§ 20, stk. 6", "20", 1⟩, ⟨"§ 20, stk. 6", "20", 2⟩, ⟨"§ 20, stk. 6", "20", 3⟩, ⟨"§ 20, stk. 6", "20", 4⟩, ⟨"§ 20, stk. 6", "20", 5⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 22, stk. 3", "11", 0⟩, ⟨"§ 23, stk. 1", "14", 0⟩, ⟨"§ 23, stk. 2", "20", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170144105
