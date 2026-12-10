import DkLaw.Basic

namespace DkLaw.D.A19800038429
open DkLaw

def law : Law :=
  ⟨"A19800038429", "/eli/lta/1980/384", "LBKH",
   "Bekendtgørelse af Lov om folkekirkens lønningsvæsen m.m.", "",
   (.node (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 3, []⟩ .leaf)) "14" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ .leaf) "17" ⟨"active", 4, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 3, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "20" ⟨"active", 2, []⟩ .leaf) "21" ⟨"repealed", 0, []⟩ (.node .leaf "22" ⟨"repealed", 0, []⟩ .leaf)) "23" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "24" ⟨"repealed", 0, []⟩ .leaf) "25" ⟨"repealed", 0, []⟩ .leaf) "26" ⟨"repealed", 0, []⟩ (.node .leaf "27" ⟨"active", 5, []⟩ .leaf)))) "28" ⟨"active", 1, []⟩ (.node (.node (.node (.node (.node .leaf "29" ⟨"active", 4, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf) "30" ⟨"active", 1, []⟩ (.node (.node .leaf "31" ⟨"active", 1, []⟩ .leaf) "32" ⟨"active", 6, []⟩ .leaf)) "33" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "34" ⟨"active", 3, []⟩ .leaf) "35" ⟨"active", 3, []⟩ .leaf) "36" ⟨"active", 1, []⟩ (.node .leaf "37" ⟨"active", 1, []⟩ .leaf))) "38" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "39" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 1, []⟩ .leaf) "40" ⟨"active", 1, []⟩ (.node .leaf "41" ⟨"active", 1, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 7, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 2", "7", 0⟩, ⟨"§ 3, stk. 3", "8", 0⟩, ⟨"§ 4", "13", 0⟩, ⟨"§ 4", "32", 5⟩, ⟨"§ 6, stk. 3", "1", 0⟩, ⟨"§ 17, stk. 1", "29", 0⟩, ⟨"§ 18", "9", 0⟩, ⟨"§ 18", "17", 0⟩, ⟨"§ 18", "16", 0⟩, ⟨"§ 29, stk. 4", "29", 2⟩, ⟨"§ 35, stk. 1", "6", 0⟩, ⟨"§ 35, stk. 1", "7", 0⟩, ⟨"§ 35, stk. 1", "24", 0⟩, ⟨"§ 35, stk. 1", "25", 0⟩, ⟨"§ 35, stk. 2", "68", 0⟩, ⟨"§ 35, stk. 2", "76", 0⟩, ⟨"§ 35, stk. 2", "91", 0⟩, ⟨"§ 35, stk. 2", "92", 0⟩, ⟨"§ 41", "2", 0⟩, ⟨"§ 41", "4", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 35, stk. 1", "§ 24", "repealed_para"⟩, ⟨"§ 35, stk. 1", "§ 25", "repealed_para"⟩, ⟨"§ 35, stk. 2", "§ 68", "missing_para"⟩, ⟨"§ 35, stk. 2", "§ 76", "missing_para"⟩, ⟨"§ 35, stk. 2", "§ 91", "missing_para"⟩, ⟨"§ 35, stk. 2", "§ 92", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19800038429
