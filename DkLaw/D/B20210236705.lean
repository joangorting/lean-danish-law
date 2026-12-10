import DkLaw.Basic

namespace DkLaw.D.B20210236705
open DkLaw

def law : Law :=
  ⟨"B20210236705", "/eli/lta/2021/2367", "BEKH",
   "Bekendtgørelse om elevråd ved institutioner for almengymnasial uddannelse, almen voksenuddannelse, erhvervsrettet uddannelse eller forberedende grunduddannelse samt private institutioner for gymnasial", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 2, []⟩ .leaf) "16" ⟨"active", 2, []⟩ (.node .leaf "17" ⟨"active", 2, []⟩ .leaf))) "18" ⟨"active", 2, []⟩ (.node (.node (.node (.node .leaf "19" ⟨"active", 2, []⟩ .leaf) "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ (.node .leaf "4" ⟨"active", 2, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 2, []⟩ .leaf) "8" ⟨"active", 2, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "1", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 5, stk. 1", "1", 0⟩, ⟨"§ 5, stk. 2", "1", 0⟩, ⟨"§ 5, stk. 3", "1", 0⟩, ⟨"§ 7, stk. 1", "1", 0⟩, ⟨"§ 7, stk. 2", "12", 2⟩, ⟨"§ 8, stk. 1", "12", 1⟩, ⟨"§ 10, stk. 2", "12", 2⟩, ⟨"§ 12, stk. 1", "8", 1⟩, ⟨"§ 12, stk. 2", "6", 2⟩, ⟨"§ 13", "8", 1⟩, ⟨"§ 13", "12", 1⟩, ⟨"§ 15, stk. 2", "11", 1⟩, ⟨"§ 16, stk. 2", "8", 1⟩, ⟨"§ 16, stk. 2", "12", 1⟩, ⟨"§ 17, stk. 2", "17", 1⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210236705
