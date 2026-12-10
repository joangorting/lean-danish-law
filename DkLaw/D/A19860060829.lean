import DkLaw.Basic

namespace DkLaw.D.A19860060829
open DkLaw

def law : Law :=
  ⟨"A19860060829", "/eli/lta/1986/608", "LBKH",
   "Bekendtgørelse af lov om ikrafttræden af borgerlig straffelov m.m. (Ikrafttrædelsesloven)", "Ikrafttrædelsesloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 4, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "14" ⟨"repealed", 0, []⟩ .leaf)) "15" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 3, []⟩ .leaf) "18" ⟨"active", 4, []⟩ (.node .leaf "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 2, []⟩ .leaf) "28" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"repealed", 0, []⟩ .leaf)) "5" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"repealed", 0, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "3", 0⟩, ⟨"§ 3, stk. 1", "5", 0⟩, ⟨"§ 3, stk. 1", "6", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "7", 0⟩, ⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "81", 0⟩, ⟨"§ 3, stk. 1", "14", 0⟩, ⟨"§ 3, stk. 1", "33", 0⟩, ⟨"§ 3, stk. 1", "19", 0⟩, ⟨"§ 3, stk. 1", "13", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 1", "12", 0⟩, ⟨"§ 3, stk. 1", "16", 0⟩, ⟨"§ 3, stk. 1", "10", 0⟩, ⟨"§ 3, stk. 1", "20", 0⟩, ⟨"§ 3, stk. 1", "22", 0⟩, ⟨"§ 3, stk. 1", "21", 0⟩, ⟨"§ 5", "6", 0⟩, ⟨"§ 10, stk. 1", "13", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 3, stk. 1", "§ 4", "repealed_para"⟩, ⟨"§ 3, stk. 1", "§ 81", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 14", "repealed_para"⟩, ⟨"§ 3, stk. 1", "§ 33", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 13", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 12", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 22", "missing_para"⟩, ⟨"§ 3, stk. 1", "§ 21", "missing_para"⟩, ⟨"§ 10, stk. 1", "§ 13", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19860060829
