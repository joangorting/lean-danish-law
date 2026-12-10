import DkLaw.Basic

namespace DkLaw.D.A19920068129
open DkLaw

def law : Law :=
  ⟨"A19920068129", "/eli/lta/1992/681", "LBKH",
   "Bekendtgørelse af lov om depositum ved ungdomsuddannelser og videregående uddannelser og gebyr ved prøveforberedende enkeltfagsundervisning til højere forberedelseseksamen m.v.", "Depositumloven",
   (.node (.node (.node (.node .leaf "1" ⟨"repealed", 0, []⟩ .leaf) "2" ⟨"repealed", 0, []⟩ .leaf) "3" ⟨"repealed", 0, []⟩ (.node (.node .leaf "4" ⟨"repealed", 0, []⟩ .leaf) "5" ⟨"repealed", 0, []⟩ .leaf)) "6" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "7" ⟨"repealed", 0, []⟩ .leaf) "7 a" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 1, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 3", "5", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 2, stk. 3", "§ 5", "repealed_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A19920068129
