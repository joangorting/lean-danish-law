import DkLaw.Basic

namespace DkLaw.D.A20200215329
open DkLaw

def law : Law :=
  ⟨"A20200215329", "/eli/lta/2020/2153", "LBKH",
   "Bekendtgørelse af lov om afgift af ansvarsforsikringer for motorkøretøjer m.v. (motoransvarsforsikringsafgiftsloven)", "Motoransvarsforsikringsafgiftsloven",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 5, []⟩ .leaf) "11" ⟨"repealed", 0, []⟩ (.node (.node .leaf "12" ⟨"repealed", 0, []⟩ .leaf) "12 a" ⟨"repealed", 0, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"repealed", 0, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "3" ⟨"active", 5, []⟩ .leaf) "4" ⟨"active", 2, []⟩ .leaf) "5" ⟨"active", 2, []⟩ (.node .leaf "5 a" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "6 a" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 3, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 1", "1", 0⟩, ⟨"§ 2, stk. 2", "2", 3⟩, ⟨"§ 2, stk. 2", "2", 5⟩, ⟨"§ 2, stk. 3", "2", 1⟩, ⟨"§ 2, stk. 3", "2", 4⟩, ⟨"§ 2, stk. 4", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 5", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 2⟩, ⟨"§ 2, stk. 6", "2", 3⟩, ⟨"§ 2, stk. 6", "2", 4⟩, ⟨"§ 2, stk. 6", "2", 5⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 2", "3", 1⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 2⟩, ⟨"§ 3, stk. 4", "3", 1⟩, ⟨"§ 3, stk. 5", "3", 3⟩, ⟨"§ 4, stk. 2", "3", 2⟩, ⟨"§ 4, stk. 2", "3", 4⟩, ⟨"§ 4, stk. 2", "3", 3⟩, ⟨"§ 4, stk. 2", "3", 5⟩, ⟨"§ 5, stk. 1", "3", 0⟩, ⟨"§ 5 a, stk. 1", "3", 2⟩, ⟨"§ 5 a, stk. 1", "3", 4⟩, ⟨"§ 5 a, stk. 2", "3", 3⟩, ⟨"§ 6", "3", 2⟩, ⟨"§ 6", "3", 4⟩, ⟨"§ 6", "3", 3⟩, ⟨"§ 6", "3", 5⟩, ⟨"§ 6", "5 a", 2⟩, ⟨"§ 7, stk. 3", "7", 1⟩, ⟨"§ 9, stk. 1", "5", 0⟩, ⟨"§ 9, stk. 1", "5 a", 0⟩, ⟨"§ 10, stk. 1", "2", 6⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 10, stk. 1", "5", 1⟩, ⟨"§ 10, stk. 1", "5 a", 0⟩, ⟨"§ 10, stk. 1", "7", 2⟩, ⟨"§ 14", "15", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 14", "§ 15", "repealed_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20200215329
