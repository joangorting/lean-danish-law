import DkLaw.Basic

namespace DkLaw.D.B20260104105
open DkLaw

def law : Law :=
  ⟨"B20260104105", "/eli/lta/2026/1041", "BEKH",
   "Bekendtgørelse om import, transit og omladning af sendinger af planter og planteprodukter m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 3, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node .leaf "14" ⟨"active", 2, []⟩ .leaf) "15" ⟨"active", 1, []⟩ (.node .leaf "16" ⟨"active", 4, []⟩ .leaf))) "17" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf) "4" ⟨"active", 1, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 4, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 6", "4", 0⟩, ⟨"§ 8, stk. 1", "9", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 8, stk. 4", "9", 0⟩, ⟨"§ 8, stk. 4", "10", 0⟩, ⟨"§ 9, stk. 1", "10", 0⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 14, stk. 1", "4", 0⟩, ⟨"§ 14, stk. 1", "10", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20260104105
