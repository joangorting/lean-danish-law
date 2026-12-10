import DkLaw.Basic

namespace DkLaw.D.B20180076805
open DkLaw

def law : Law :=
  ⟨"B20180076805", "/eli/lta/2018/768", "BEKH",
   "Bekendtgørelse om tilskud m.v. til private institutioner for gymnasiale uddannelser", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 10, []⟩ (.node .leaf "11" ⟨"active", 4, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 4, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 1, []⟩ .leaf))) "22" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 5, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 2, []⟩ .leaf))) "3" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 1, []⟩ .leaf)) "7" ⟨"active", 6, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 10, stk. 7", "10", 4⟩, ⟨"§ 10, stk. 7", "10", 5⟩, ⟨"§ 10, stk. 9", "10", 1⟩, ⟨"§ 10, stk. 9", "10", 3⟩, ⟨"§ 10, stk. 10", "10", 3⟩, ⟨"§ 10, stk. 10", "10", 2⟩, ⟨"§ 12, stk. 1", "12", 2⟩, ⟨"§ 12, stk. 1", "12", 3⟩, ⟨"§ 12, stk. 1", "12", 4⟩, ⟨"§ 12, stk. 1", "12", 5⟩, ⟨"§ 14, stk. 3", "16", 0⟩, ⟨"§ 14, stk. 3", "18", 0⟩, ⟨"§ 14, stk. 3", "14", 1⟩, ⟨"§ 15", "14", 1⟩, ⟨"§ 15", "14", 2⟩, ⟨"§ 15", "14", 3⟩, ⟨"§ 15", "14", 4⟩, ⟨"§ 16", "14", 3⟩, ⟨"§ 17", "14", 2⟩, ⟨"§ 18", "14", 4⟩, ⟨"§ 18", "14", 3⟩, ⟨"§ 19", "17", 0⟩, ⟨"§ 20", "17", 0⟩, ⟨"§ 20", "18", 0⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 24, stk. 1", "24", 3⟩, ⟨"§ 24, stk. 1", "24", 4⟩, ⟨"§ 24, stk. 1", "24", 5⟩, ⟨"§ 24, stk. 4", "24", 3⟩, ⟨"§ 24, stk. 5", "24", 3⟩, ⟨"§ 27", "1", 0⟩, ⟨"§ 27", "6", 0⟩, ⟨"§ 27", "7", 0⟩, ⟨"§ 27", "8", 0⟩, ⟨"§ 28, stk. 2", "28", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 12, stk. 1", "§ 12, stk. 5", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180076805
