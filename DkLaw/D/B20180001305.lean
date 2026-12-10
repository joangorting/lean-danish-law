import DkLaw.Basic

namespace DkLaw.D.B20180001305
open DkLaw

def law : Law :=
  ⟨"B20180001305", "/eli/lta/2018/13", "BEKH",
   "Bekendtgørelse om Folkekirkens Uddannelses- og Videnscenter", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 6, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 1, []⟩ .leaf)) "22" ⟨"active", 5, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "24" ⟨"active", 3, []⟩ (.node .leaf "25" ⟨"active", 2, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 3, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 4, []⟩ .leaf)) "30" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 1, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node .leaf "34" ⟨"active", 2, []⟩ .leaf))) "35" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "36" ⟨"active", 2, []⟩ .leaf) "37" ⟨"active", 6, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 5, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8, stk. 1", "7", 0⟩, ⟨"§ 18, stk. 2", "19", 0⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 24, stk. 3", "24", 1⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 26, stk. 2", "26", 1⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 28, stk. 1", "1", 0⟩, ⟨"§ 28, stk. 2", "25", 1⟩, ⟨"§ 29, stk. 1", "28", 1⟩, ⟨"§ 29, stk. 1", "28", 2⟩, ⟨"§ 32", "25", 2⟩, ⟨"§ 37, stk. 6", "37", 2⟩, ⟨"§ 37, stk. 6", "37", 4⟩, ⟨"§ 37, stk. 6", "37", 5⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180001305
