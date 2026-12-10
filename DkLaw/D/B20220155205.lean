import DkLaw.Basic

namespace DkLaw.D.B20220155205
open DkLaw

def law : Law :=
  ⟨"B20220155205", "/eli/lta/2022/1552", "BEKH",
   "Bekendtgørelse om udbetaling af tilskud fra Arbejdsgivernes Uddannelsesbidrag til faglige udvalg og til institutioner m.v., der udbyder erhvervsuddannelse", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 2, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ (.node .leaf "21" ⟨"active", 2, []⟩ .leaf)) "22" ⟨"active", 1, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 1, []⟩ (.node .leaf "25" ⟨"active", 1, []⟩ .leaf)))) "26" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 4, []⟩ .leaf) "29" ⟨"active", 2, []⟩ (.node .leaf "3" ⟨"active", 1, []⟩ .leaf)) "30" ⟨"active", 6, []⟩ (.node (.node .leaf "31" ⟨"active", 4, []⟩ .leaf) "32" ⟨"active", 3, []⟩ (.node .leaf "33" ⟨"active", 2, []⟩ .leaf))) "34" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "35" ⟨"active", 1, []⟩ .leaf) "36" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 5, []⟩ (.node .leaf "5" ⟨"active", 3, []⟩ .leaf)) "6" ⟨"active", 3, []⟩ (.node (.node .leaf "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3", "2", 0⟩, ⟨"§ 4, stk. 1", "6", 0⟩, ⟨"§ 4, stk. 1", "9", 0⟩, ⟨"§ 4, stk. 1", "2", 0⟩, ⟨"§ 4, stk. 2", "4", 5⟩, ⟨"§ 4, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 1", "2", 0⟩, ⟨"§ 7, stk. 1", "2", 0⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 9", "2", 0⟩, ⟨"§ 14, stk. 2", "12", 3⟩, ⟨"§ 18, stk. 1", "18", 2⟩, ⟨"§ 18, stk. 1", "18", 3⟩, ⟨"§ 18, stk. 1", "18", 4⟩, ⟨"§ 18, stk. 1", "18", 5⟩, ⟨"§ 18, stk. 1", "18", 6⟩, ⟨"§ 18, stk. 4", "18", 3⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 26, stk. 1", "16", 0⟩, ⟨"§ 28, stk. 1", "27", 0⟩, ⟨"§ 29, stk. 2", "29", 1⟩, ⟨"§ 30, stk. 2", "30", 1⟩, ⟨"§ 30, stk. 3", "30", 1⟩, ⟨"§ 30, stk. 4", "30", 1⟩, ⟨"§ 30, stk. 6", "19", 0⟩, ⟨"§ 30, stk. 6", "20", 0⟩, ⟨"§ 30, stk. 6", "27", 0⟩, ⟨"§ 31, stk. 2", "21", 1⟩, ⟨"§ 31, stk. 2", "23", 0⟩, ⟨"§ 31, stk. 2", "25", 0⟩, ⟨"§ 31, stk. 2", "27", 0⟩, ⟨"§ 32, stk. 2", "13", 1⟩, ⟨"§ 32, stk. 2", "1", 0⟩, ⟨"§ 33, stk. 1", "27", 0⟩, ⟨"§ 33, stk. 1", "32", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220155205
