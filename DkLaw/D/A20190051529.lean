import DkLaw.Basic

namespace DkLaw.D.A20190051529
open DkLaw

def law : Law :=
  ⟨"A20190051529", "/eli/lta/2019/515", "LBKH",
   "Bekendtgørelse af lov om detailsalg fra butikker m.v.", "Lukkeloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "1 a" ⟨"active", 4, []⟩ .leaf) "1 b" ⟨"active", 2, []⟩ (.node .leaf "1 c" ⟨"active", 2, []⟩ .leaf)) "10" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "11" ⟨"repealed", 0, []⟩ .leaf) "12" ⟨"active", 1, []⟩ .leaf) "13" ⟨"active", 1, []⟩ (.node .leaf "14" ⟨"active", 1, []⟩ .leaf))) "15" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "16" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 8, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 3, []⟩ (.node .leaf "9" ⟨"active", 4, [4]⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 1⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 1", "2", 1⟩, ⟨"§ 4, stk. 1", "5", 1⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "2", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 5, stk. 5", "5", 2⟩, ⟨"§ 5, stk. 5", "5", 3⟩, ⟨"§ 5, stk. 6", "5", 1⟩, ⟨"§ 5, stk. 7", "5", 1⟩, ⟨"§ 5, stk. 8", "5", 1⟩, ⟨"§ 5, stk. 8", "5", 4⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 7, stk. 1", "2", 1⟩, ⟨"§ 8, stk. 2", "14", 0⟩, ⟨"§ 8, stk. 2", "15", 0⟩, ⟨"§ 8, stk. 3", "18", 0⟩, ⟨"§ 8, stk. 3", "19", 0⟩, ⟨"§ 9, stk. 2", "2", 1⟩, ⟨"§ 9, stk. 2", "5", 1⟩, ⟨"§ 9, stk. 3", "2", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8, stk. 3", "§ 18", "missing_para"⟩, ⟨"§ 8, stk. 3", "§ 19", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20190051529
