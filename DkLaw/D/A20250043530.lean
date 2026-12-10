import DkLaw.Basic

namespace DkLaw.D.A20250043530
open DkLaw

def law : Law :=
  ⟨"A20250043530", "/eli/lta/2025/435", "LOVH",
   "Lov om sikkerhed og beredskab i telesektoren", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 4, []⟩ .leaf)) "13" ⟨"active", 7, []⟩ (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 2, []⟩ .leaf))) "17" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "20" ⟨"active", 1, []⟩ .leaf)) "21" ⟨"active", 4, []⟩ (.node (.node .leaf "22" ⟨"active", 2, []⟩ .leaf) "23" ⟨"active", 1, []⟩ (.node .leaf "24" ⟨"active", 1, []⟩ .leaf)))) "25" ⟨"active", 3, []⟩ (.node (.node (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 2, []⟩ (.node .leaf "29" ⟨"active", 1, []⟩ .leaf)) "3" ⟨"active", 3, []⟩ (.node (.node .leaf "30" ⟨"active", 1, []⟩ .leaf) "31" ⟨"active", 3, []⟩ (.node .leaf "32" ⟨"active", 3, []⟩ .leaf))) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 4, stk. 1", "3", 0⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 1⟩, ⟨"§ 6, stk. 1", "5", 2⟩, ⟨"§ 6, stk. 1", "5", 3⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 8, stk. 1", "17", 0⟩, ⟨"§ 8, stk. 2", "9", 0⟩, ⟨"§ 9, stk. 1", "8", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 2", "8", 0⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 10, stk. 3", "10", 1⟩, ⟨"§ 11, stk. 1", "8", 3⟩, ⟨"§ 12, stk. 1", "8", 3⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 14", "8", 2⟩, ⟨"§ 14", "10", 0⟩, ⟨"§ 15", "7", 5⟩, ⟨"§ 16, stk. 1", "13", 3⟩, ⟨"§ 18, stk. 1", "5", 1⟩, ⟨"§ 19, stk. 2", "19", 1⟩, ⟨"§ 21, stk. 1", "20", 0⟩, ⟨"§ 21, stk. 3", "21", 1⟩, ⟨"§ 21, stk. 4", "21", 1⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 24", "20", 0⟩, ⟨"§ 24", "21", 0⟩, ⟨"§ 24", "23", 0⟩, ⟨"§ 25, stk. 1", "13", 5⟩, ⟨"§ 25, stk. 1", "13", 7⟩, ⟨"§ 25, stk. 1", "18", 1⟩, ⟨"§ 25, stk. 1", "18", 2⟩, ⟨"§ 25, stk. 1", "7", 5⟩, ⟨"§ 25, stk. 1", "19", 0⟩, ⟨"§ 25, stk. 1", "22", 0⟩, ⟨"§ 25, stk. 2", "25", 1⟩, ⟨"§ 25, stk. 3", "25", 1⟩, ⟨"§ 27, stk. 2", "27", 1⟩, ⟨"§ 31, stk. 1", "5", 1⟩, ⟨"§ 31, stk. 1", "5", 2⟩, ⟨"§ 31, stk. 1", "7", 1⟩, ⟨"§ 31, stk. 1", "7", 2⟩, ⟨"§ 31, stk. 1", "7", 3⟩, ⟨"§ 31, stk. 1", "8", 2⟩, ⟨"§ 31, stk. 1", "9", 1⟩, ⟨"§ 31, stk. 1", "11", 1⟩, ⟨"§ 31, stk. 1", "11", 2⟩, ⟨"§ 31, stk. 1", "16", 1⟩, ⟨"§ 31, stk. 1", "21", 1⟩, ⟨"§ 31, stk. 1", "13", 5⟩, ⟨"§ 31, stk. 1", "18", 1⟩, ⟨"§ 31, stk. 1", "18", 2⟩, ⟨"§ 31, stk. 1", "19", 1⟩, ⟨"§ 31, stk. 1", "22", 1⟩, ⟨"§ 32, stk. 3", "7", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20250043530
