import DkLaw.Basic

namespace DkLaw.D.B20210217605
open DkLaw

def law : Law :=
  ⟨"B20210217605", "/eli/lta/2021/2176", "BEKH",
   "Bekendtgørelse om generelt informeret samtykke til mindre behandlinger af varigt inhabile patienter", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 3, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 3, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 3, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1", "7", 0⟩, ⟨"§ 1", "8", 0⟩, ⟨"§ 1", "11", 0⟩, ⟨"§ 3, stk. 2", "8", 0⟩, ⟨"§ 7, stk. 2", "7", 1⟩, ⟨"§ 10, stk. 1", "9", 1⟩, ⟨"§ 11, stk. 2", "11", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210217605
