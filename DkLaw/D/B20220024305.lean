import DkLaw.Basic

namespace DkLaw.D.B20220024305
open DkLaw

def law : Law :=
  ⟨"B20220024305", "/eli/lta/2022/243", "BEKH",
   "Bekendtgørelse om mindre erhvervsfartøjers og lastfartøjers bygning og udstyr m.v.", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 5, []⟩ .leaf) "10" ⟨"active", 2, []⟩ (.node .leaf "11" ⟨"active", 1, []⟩ .leaf)) "12" ⟨"active", 1, []⟩ (.node (.node .leaf "13" ⟨"active", 5, []⟩ .leaf) "14" ⟨"active", 5, []⟩ (.node .leaf "15" ⟨"active", 4, []⟩ .leaf))) "2" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 2, []⟩ (.node .leaf "5" ⟨"active", 2, []⟩ .leaf)) "6" ⟨"active", 2, []⟩ (.node (.node .leaf "7" ⟨"active", 5, []⟩ .leaf) "8" ⟨"active", 11, []⟩ (.node .leaf "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "5", 0⟩, ⟨"§ 1, stk. 2", "8", 0⟩, ⟨"§ 1, stk. 2", "10", 0⟩, ⟨"§ 1, stk. 2", "11", 0⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 3", "1", 1⟩, ⟨"§ 8, stk. 6", "10", 1⟩, ⟨"§ 8, stk. 7", "7", 0⟩, ⟨"§ 8, stk. 7", "8", 6⟩, ⟨"§ 13, stk. 3", "13", 2⟩, ⟨"§ 14, stk. 2", "13", 2⟩, ⟨"§ 14, stk. 2", "13", 3⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220024305
