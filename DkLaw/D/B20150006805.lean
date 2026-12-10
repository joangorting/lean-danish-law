import DkLaw.Basic

namespace DkLaw.D.B20150006805
open DkLaw

def law : Law :=
  ⟨"B20150006805", "/eli/lta/2015/68", "BEKH",
   "Bekendtgørelse om tilskud til ændret afvanding", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 5, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 4, []⟩ .leaf) "18" ⟨"active", 2, []⟩ (.node .leaf "19" ⟨"active", 6, []⟩ .leaf)) "2" ⟨"active", 1, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 7, []⟩ (.node .leaf "22" ⟨"active", 2, []⟩ .leaf)))) "23" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 2, []⟩ .leaf) "25" ⟨"active", 1, []⟩ (.node .leaf "26" ⟨"active", 7, []⟩ .leaf)) "27" ⟨"active", 1, []⟩ (.node (.node .leaf "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 6, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9", "4", 0⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 3⟩, ⟨"§ 15, stk. 5", "15", 2⟩, ⟨"§ 15, stk. 5", "15", 3⟩, ⟨"§ 17, stk. 2", "17", 1⟩, ⟨"§ 17, stk. 3", "17", 1⟩, ⟨"§ 17, stk. 4", "17", 2⟩, ⟨"§ 19, stk. 1", "24", 2⟩, ⟨"§ 19, stk. 4", "19", 3⟩, ⟨"§ 19, stk. 5", "19", 3⟩, ⟨"§ 19, stk. 6", "19", 3⟩, ⟨"§ 20", "21", 2⟩, ⟨"§ 20", "21", 3⟩, ⟨"§ 20", "21", 4⟩, ⟨"§ 20", "21", 5⟩, ⟨"§ 20", "21", 6⟩, ⟨"§ 20", "21", 7⟩, ⟨"§ 21, stk. 7", "21", 4⟩, ⟨"§ 23, stk. 2", "24", 2⟩, ⟨"§ 24, stk. 2", "19", 0⟩, ⟨"§ 25", "26", 0⟩, ⟨"§ 26, stk. 7", "24", 2⟩, ⟨"§ 28, stk. 3", "28", 1⟩, ⟨"§ 28, stk. 3", "28", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150006805
