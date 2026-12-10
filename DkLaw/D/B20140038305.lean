import DkLaw.Basic

namespace DkLaw.D.B20140038305
open DkLaw

def law : Law :=
  ⟨"B20140038305", "/eli/lta/2014/383", "BEKH",
   "Bekendtgørelse for Grønland om indførsel af sendinger af animalske produkter til eget forbrug", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 7, []⟩ .leaf) "10" ⟨"active", 1, []⟩ .leaf) "11" ⟨"active", 1, []⟩ (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "3" ⟨"active", 5, []⟩ .leaf)) "4" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 4, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 4, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 3", "5", 0⟩, ⟨"§ 7, stk. 2", "5", 0⟩, ⟨"§ 8, stk. 2", "8", 1⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 10", "1", 3⟩, ⟨"§ 10", "1", 5⟩, ⟨"§ 10", "3", 5⟩, ⟨"§ 10", "4", 0⟩, ⟨"§ 10", "5", 2⟩, ⟨"§ 10", "6", 2⟩, ⟨"§ 10", "7", 4⟩, ⟨"§ 10", "8", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20140038305
