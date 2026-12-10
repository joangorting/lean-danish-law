import DkLaw.Basic

namespace DkLaw.D.B20130057305
open DkLaw

def law : Law :=
  ⟨"B20130057305", "/eli/lta/2013/573", "BEKH",
   "Bekendtgørelse om registrering af køretøjer i Grønland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 4, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 3, []⟩ .leaf) "14" ⟨"active", 3, []⟩ (.node .leaf "15" ⟨"active", 3, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 2, []⟩ .leaf) "18" ⟨"active", 5, []⟩ (.node .leaf "19" ⟨"active", 3, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 6, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf))) "22" ⟨"active", 4, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 6, []⟩ (.node .leaf "25" ⟨"active", 5, []⟩ .leaf)) "26" ⟨"active", 2, []⟩ (.node (.node .leaf "27" ⟨"active", 3, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 5, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "3", 0⟩, ⟨"§ 1, stk. 3", "7", 0⟩, ⟨"§ 1, stk. 3", "9", 3⟩, ⟨"§ 1, stk. 3", "10", 1⟩, ⟨"§ 1, stk. 3", "19", 0⟩, ⟨"§ 1, stk. 4", "13", 0⟩, ⟨"§ 1, stk. 4", "14", 0⟩, ⟨"§ 2, stk. 1", "24", 0⟩, ⟨"§ 2, stk. 3", "3", 2⟩, ⟨"§ 6, stk. 1", "3", 0⟩, ⟨"§ 7", "2", 0⟩, ⟨"§ 7", "5", 0⟩, ⟨"§ 9, stk. 2", "1", 4⟩, ⟨"§ 10, stk. 3", "13", 0⟩, ⟨"§ 10, stk. 4", "3", 2⟩, ⟨"§ 12", "10", 0⟩, ⟨"§ 13, stk. 2", "1", 4⟩, ⟨"§ 13, stk. 3", "12", 0⟩, ⟨"§ 15, stk. 3", "16", 3⟩, ⟨"§ 17, stk. 2", "23", 0⟩, ⟨"§ 18, stk. 1", "22", 0⟩, ⟨"§ 22, stk. 4", "18", 2⟩, ⟨"§ 22, stk. 4", "20", 4⟩, ⟨"§ 22, stk. 4", "20", 5⟩, ⟨"§ 22, stk. 4", "21", 0⟩, ⟨"§ 24, stk. 1", "25", 0⟩, ⟨"§ 24, stk. 6", "25", 0⟩, ⟨"§ 25, stk. 1", "2", 1⟩, ⟨"§ 25, stk. 3", "24", 0⟩, ⟨"§ 25, stk. 3", "25", 2⟩, ⟨"§ 25, stk. 4", "25", 2⟩, ⟨"§ 25, stk. 5", "19", 0⟩, ⟨"§ 25, stk. 5", "20", 1⟩, ⟨"§ 25, stk. 5", "20", 2⟩, ⟨"§ 25, stk. 5", "20", 3⟩, ⟨"§ 25, stk. 5", "20", 4⟩, ⟨"§ 25, stk. 5", "20", 5⟩, ⟨"§ 25, stk. 5", "21", 0⟩, ⟨"§ 26, stk. 1", "2", 0⟩, ⟨"§ 26, stk. 1", "3", 0⟩, ⟨"§ 26, stk. 1", "6", 0⟩, ⟨"§ 26, stk. 1", "7", 0⟩, ⟨"§ 26, stk. 1", "14", 0⟩, ⟨"§ 26, stk. 1", "16", 0⟩, ⟨"§ 26, stk. 1", "18", 0⟩, ⟨"§ 26, stk. 1", "23", 0⟩, ⟨"§ 26, stk. 1", "25", 0⟩, ⟨"§ 27, stk. 2", "11", 0⟩, ⟨"§ 27, stk. 2", "15", 0⟩, ⟨"§ 27, stk. 2", "18", 0⟩, ⟨"§ 27, stk. 2", "23", 0⟩, ⟨"§ 29, stk. 1", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130057305
