import DkLaw.Basic

namespace DkLaw.D.A20210202629
open DkLaw

def law : Law :=
  ⟨"A20210202629", "/eli/lta/2021/2026", "LBKH",
   "Bekendtgørelse af lov om lens, stamhuses og fideikommisgodsers samt de herhen hørende fideikommiskapitalers overgang til fri ejendom", "Lensafløsningsloven",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "2" ⟨"active", 3, []⟩ (.node (.node .leaf "3" ⟨"active", 7, []⟩ .leaf) "4" ⟨"active", 4, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf))) "5 a" ⟨"repealed", 0, []⟩ (.node (.node (.node .leaf "5 b" ⟨"repealed", 0, []⟩ .leaf) "5 c" ⟨"repealed", 0, []⟩ (.node .leaf "6" ⟨"active", 3, []⟩ .leaf)) "7" ⟨"active", 2, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "3", 0⟩, ⟨"§ 2, stk. 1", "9", 0⟩, ⟨"§ 2, stk. 2", "6", 0⟩, ⟨"§ 3, stk. 1", "1", 0⟩, ⟨"§ 3, stk. 1", "2", 0⟩, ⟨"§ 3, stk. 4", "2", 0⟩, ⟨"§ 3, stk. 6", "1", 0⟩, ⟨"§ 4, stk. 3", "9", 0⟩, ⟨"§ 5, stk. 2", "27", 0⟩, ⟨"§ 6, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 8", "9", 0⟩, ⟨"§ 9, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 5, stk. 2", "§ 27", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.A20210202629
