import DkLaw.Basic

namespace DkLaw.D.B20220122605
open DkLaw

def law : Law :=
  ⟨"B20220122605", "/eli/lta/2022/1226", "BEKH",
   "Bekendtgørelse om økonomiske og administrative forhold for modtagere af driftstilskud fra Social- og Ældreministeriet", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 6, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 6, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 5, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"active", 3, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 1, []⟩ .leaf) "24" ⟨"active", 1, []⟩ .leaf)) "25" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 2, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node .leaf "29" ⟨"active", 3, []⟩ .leaf)))) "3" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "30" ⟨"active", 6, []⟩ .leaf) "31" ⟨"active", 2, []⟩ .leaf) "32" ⟨"active", 5, []⟩ (.node (.node .leaf "33" ⟨"active", 3, []⟩ .leaf) "34" ⟨"active", 2, []⟩ .leaf)) "35" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "36" ⟨"active", 3, []⟩ .leaf) "37" ⟨"active", 2, []⟩ .leaf) "38" ⟨"active", 1, []⟩ (.node (.node .leaf "39" ⟨"active", 7, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf))) "40" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "41" ⟨"active", 1, []⟩ .leaf) "42" ⟨"active", 1, []⟩ .leaf) "43" ⟨"active", 1, []⟩ (.node (.node .leaf "44" ⟨"active", 2, []⟩ .leaf) "45" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "1", 2⟩, ⟨"§ 1, stk. 5", "1", 3⟩, ⟨"§ 1, stk. 5", "1", 4⟩, ⟨"§ 1, stk. 5", "1", 2⟩, ⟨"§ 14, stk. 1", "16", 0⟩, ⟨"§ 14, stk. 1", "24", 0⟩, ⟨"§ 16", "17", 0⟩, ⟨"§ 16", "24", 0⟩, ⟨"§ 18, stk. 1", "12", 0⟩, ⟨"§ 18, stk. 1", "15", 0⟩, ⟨"§ 25", "4", 0⟩, ⟨"§ 25", "7", 0⟩, ⟨"§ 25", "11", 0⟩, ⟨"§ 33, stk. 3", "27", 0⟩, ⟨"§ 33, stk. 3", "30", 0⟩, ⟨"§ 38", "4", 0⟩, ⟨"§ 38", "10", 0⟩, ⟨"§ 38", "26", 0⟩, ⟨"§ 38", "37", 0⟩, ⟨"§ 39, stk. 5", "39", 1⟩, ⟨"§ 39, stk. 5", "39", 2⟩, ⟨"§ 39, stk. 5", "39", 7⟩, ⟨"§ 39, stk. 7", "39", 1⟩, ⟨"§ 40, stk. 2", "40", 1⟩, ⟨"§ 44, stk. 2", "44", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220122605
