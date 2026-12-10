import DkLaw.Basic

namespace DkLaw.D.B20170035405
open DkLaw

def law : Law :=
  ⟨"B20170035405", "/eli/lta/2017/354", "BEKH",
   "Bekendtgørelse om uddannelsen til professionsbachelor som pædagog", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 2, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 1, []⟩ .leaf))) "16" ⟨"active", 5, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 5, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "20" ⟨"active", 6, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf))) "22" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 3, []⟩ .leaf)) "26" ⟨"active", 1, []⟩ (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 5, []⟩ (.node .leaf "29" ⟨"active", 4, []⟩ .leaf))) "3" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 4, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "6" ⟨"active", 2, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 8, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 6, stk. 2", "4", 3⟩, ⟨"§ 7, stk. 1", "4", 2⟩, ⟨"§ 7, stk. 1", "4", 3⟩, ⟨"§ 8, stk. 7", "21", 2⟩, ⟨"§ 8, stk. 8", "8", 2⟩, ⟨"§ 8, stk. 8", "8", 3⟩, ⟨"§ 8, stk. 8", "8", 4⟩, ⟨"§ 10, stk. 2", "8", 5⟩, ⟨"§ 11, stk. 2", "8", 3⟩, ⟨"§ 11, stk. 3", "10", 2⟩, ⟨"§ 16, stk. 1", "6", 1⟩, ⟨"§ 16, stk. 2", "6", 2⟩, ⟨"§ 16, stk. 3", "6", 2⟩, ⟨"§ 20, stk. 1", "21", 0⟩, ⟨"§ 21, stk. 1", "15", 0⟩, ⟨"§ 21, stk. 2", "12", 0⟩, ⟨"§ 21, stk. 2", "25", 0⟩, ⟨"§ 21, stk. 2", "27", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 27, stk. 1", "4", 0⟩, ⟨"§ 28, stk. 3", "28", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170035405
