import DkLaw.Basic

namespace DkLaw.D.B20150141305
open DkLaw

def law : Law :=
  ⟨"B20150141305", "/eli/lta/2015/1413", "BEKH",
   "Bekendtgørelse om taksationskommissioner og overtaksationskommissioner", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node .leaf "12" ⟨"active", 1, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 4, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 3", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 2⟩, ⟨"§ 3, stk. 1", "15", 0⟩, ⟨"§ 3, stk. 1", "44", 4⟩, ⟨"§ 3, stk. 1", "47", 0⟩, ⟨"§ 3, stk. 1", "99", 5⟩, ⟨"§ 3, stk. 1", "48", 2⟩, ⟨"§ 3, stk. 1", "48", 4⟩, ⟨"§ 3, stk. 1", "48", 5⟩, ⟨"§ 3, stk. 1", "50", 4⟩, ⟨"§ 3, stk. 1", "50", 10⟩, ⟨"§ 3, stk. 1", "50", 11⟩, ⟨"§ 3, stk. 1", "58", 1⟩, ⟨"§ 3, stk. 1", "58", 2⟩, ⟨"§ 3, stk. 1", "71", 3⟩, ⟨"§ 3, stk. 1", "92", 1⟩, ⟨"§ 3, stk. 1", "92", 3⟩, ⟨"§ 3, stk. 1", "104", 5⟩, ⟨"§ 3, stk. 1", "112", 1⟩, ⟨"§ 3, stk. 1", "124", 2⟩, ⟨"§ 3, stk. 1", "124", 7⟩, ⟨"§ 3, stk. 2", "2 a", 0⟩, ⟨"§ 3, stk. 2", "38", 3⟩, ⟨"§ 3, stk. 2", "40", 5⟩, ⟨"§ 3, stk. 2", "65", 3⟩, ⟨"§ 3, stk. 2", "72", 2⟩, ⟨"§ 3, stk. 2", "75", 0⟩, ⟨"§ 3, stk. 2", "76", 2⟩, ⟨"§ 3, stk. 2", "94", 0⟩, ⟨"§ 15", "8", 0⟩, ⟨"§ 15", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 44", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 47", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 99", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 48", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 48", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 48", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 50", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 50", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 50", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 58", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 58", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 71", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 92", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 92", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 104", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 112", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 124", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 124", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 2 a", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 38", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 40", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 65", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 72", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 75", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 76", "missing_para"⟩, ⟨"§ 3, stk. 2", "§ 94", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150141305
