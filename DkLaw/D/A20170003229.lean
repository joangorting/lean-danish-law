import DkLaw.Basic

namespace DkLaw.D.A20170003229
open DkLaw

def law : Law :=
  ⟨"A20170003229", "/eli/lta/2017/32", "LBKH",
   "Bekendtgørelse af lov om Kongeriget Danmarks Fiskeribank", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "2" ⟨"active", 1, []⟩ (.node .leaf "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node .leaf "5" ⟨"repealed", 0, []⟩ .leaf) "6" ⟨"active", 4, []⟩ (.node .leaf "6 a" ⟨"repealed", 0, []⟩ .leaf))) "6 b" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "6 c" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node .leaf "8" ⟨"active", 1, []⟩ .leaf)) "8 a" ⟨"active", 6, []⟩ (.node (.node .leaf "8 b" ⟨"active", 2, []⟩ .leaf) "8 c" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 8 a, stk. 4", "8 a", 2⟩, ⟨"§ 8 a, stk. 4", "8 a", 3⟩, ⟨"§ 8 a, stk. 6", "6 a", 0⟩, ⟨"§ 8 a, stk. 6", "6 c", 0⟩, ⟨"§ 8 c, stk. 2", "7", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 8 a, stk. 6", "§ 6 a", "repealed_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20170003229
