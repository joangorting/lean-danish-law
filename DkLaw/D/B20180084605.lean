import DkLaw.Basic

namespace DkLaw.D.B20180084605
open DkLaw

def law : Law :=
  ⟨"B20180084605", "/eli/lta/2018/846", "BEKH",
   "Bekendtgørelse om sikkerhedsarbejde i handelsskibe (Arbejdsmiljø i skibe)", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 4, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 3, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 1, []⟩ .leaf) "14" ⟨"active", 2, []⟩ (.node .leaf "15" ⟨"active", 2, []⟩ .leaf))) "16" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "17" ⟨"active", 1, []⟩ .leaf) "18" ⟨"active", 1, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf)) "2" ⟨"active", 5, []⟩ (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 1, []⟩ (.node .leaf "22" ⟨"active", 7, []⟩ .leaf)))) "23" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "24" ⟨"active", 6, []⟩ .leaf) "25" ⟨"active", 4, []⟩ (.node .leaf "26" ⟨"active", 7, []⟩ .leaf)) "27" ⟨"active", 5, []⟩ (.node (.node .leaf "28" ⟨"active", 5, []⟩ .leaf) "29" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 2, []⟩ .leaf))) "30" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "5" ⟨"active", 1, []⟩ (.node .leaf "6" ⟨"active", 4, []⟩ .leaf)) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 2, stk. 5", "3", 2⟩, ⟨"§ 6, stk. 2", "4", 2⟩, ⟨"§ 9, stk. 1", "7", 0⟩, ⟨"§ 9, stk. 2", "7", 2⟩, ⟨"§ 10", "7", 2⟩, ⟨"§ 11, stk. 2", "7", 1⟩, ⟨"§ 13", "16", 0⟩, ⟨"§ 14, stk. 2", "16", 0⟩, ⟨"§ 16, stk. 2", "16", 0⟩, ⟨"§ 17", "16", 0⟩, ⟨"§ 18", "20", 0⟩, ⟨"§ 21", "16", 0⟩, ⟨"§ 28, stk. 2", "5", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 28, stk. 2", "§ 5, stk. 2", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20180084605
