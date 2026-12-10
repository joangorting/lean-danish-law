import DkLaw.Basic

namespace DkLaw.D.B20080130805
open DkLaw

def law : Law :=
  ⟨"B20080130805", "/eli/lta/2008/1308", "BEKH",
   "Bekendtgørelse om finansielle rapporter for Arbejdsmarkedets Erhvervssygdomssikring", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "12" ⟨"active", 3, []⟩ .leaf) "13" ⟨"active", 5, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 5, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 3, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 3, []⟩ .leaf) "21" ⟨"active", 4, []⟩ .leaf) "22" ⟨"active", 2, []⟩ (.node (.node .leaf "23" ⟨"active", 2, []⟩ .leaf) "24" ⟨"active", 3, []⟩ .leaf)) "25" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "26" ⟨"active", 1, []⟩ .leaf) "27" ⟨"active", 1, []⟩ .leaf) "28" ⟨"active", 1, []⟩ (.node (.node .leaf "29" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 4, []⟩ .leaf)))) "30" ⟨"active", 2, []⟩ (.node (.node (.node (.node (.node .leaf "31" ⟨"active", 7, []⟩ .leaf) "32" ⟨"active", 2, []⟩ .leaf) "33" ⟨"active", 1, []⟩ (.node (.node .leaf "34" ⟨"active", 2, []⟩ .leaf) "35" ⟨"active", 2, []⟩ .leaf)) "36" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "37" ⟨"active", 1, []⟩ .leaf) "38" ⟨"active", 1, []⟩ .leaf) "39" ⟨"active", 3, []⟩ (.node (.node .leaf "4" ⟨"active", 3, []⟩ .leaf) "40" ⟨"active", 1, []⟩ .leaf))) "41" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "42" ⟨"active", 2, []⟩ .leaf) "43" ⟨"active", 1, []⟩ .leaf) "44" ⟨"active", 1, []⟩ (.node (.node .leaf "45" ⟨"active", 1, []⟩ .leaf) "46" ⟨"active", 1, []⟩ .leaf)) "47" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6, stk. 2", "27", 0⟩, ⟨"§ 10", "3", 2⟩, ⟨"§ 11", "3", 2⟩, ⟨"§ 12, stk. 2", "27", 0⟩, ⟨"§ 12, stk. 2", "3", 2⟩, ⟨"§ 13, stk. 5", "13", 2⟩, ⟨"§ 13, stk. 5", "13", 3⟩, ⟨"§ 13, stk. 5", "13", 4⟩, ⟨"§ 13, stk. 5", "13", 1⟩, ⟨"§ 15, stk. 3", "15", 2⟩, ⟨"§ 15, stk. 4", "15", 2⟩, ⟨"§ 17, stk. 2", "19", 0⟩, ⟨"§ 17, stk. 2", "20", 0⟩, ⟨"§ 18, stk. 2", "18", 3⟩, ⟨"§ 18, stk. 3", "18", 2⟩, ⟨"§ 19", "18", 1⟩, ⟨"§ 20, stk. 1", "18", 1⟩, ⟨"§ 20, stk. 2", "20", 1⟩, ⟨"§ 21, stk. 4", "22", 0⟩, ⟨"§ 22, stk. 1", "21", 4⟩, ⟨"§ 22, stk. 2", "22", 1⟩, ⟨"§ 26", "24", 2⟩, ⟨"§ 26", "24", 3⟩, ⟨"§ 27", "63 a", 3⟩, ⟨"§ 28", "3", 2⟩, ⟨"§ 28", "63 a", 3⟩, ⟨"§ 32, stk. 1", "4", 1⟩, ⟨"§ 32, stk. 2", "4", 1⟩, ⟨"§ 41, stk. 2", "41", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 27", "§ 63 a", "missing_para"⟩, ⟨"§ 28", "§ 63 a", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20080130805
