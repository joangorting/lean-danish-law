import DkLaw.Basic

namespace DkLaw.D.B20170058705
open DkLaw

def law : Law :=
  ⟨"B20170058705", "/eli/lta/2017/587", "BEKH",
   "Bekendtgørelse om kategorisering, klassifikation, transport samt udtømning af flydende stoffer, der transporteres i bulk, i den eksklusive økonomiske zone ved Grønland", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 3, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node .leaf "12" ⟨"active", 2, []⟩ .leaf)) "13" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "14" ⟨"active", 1, []⟩ .leaf) "15" ⟨"active", 3, []⟩ .leaf) "16" ⟨"active", 1, []⟩ (.node .leaf "17" ⟨"active", 1, []⟩ .leaf))) "18" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf) "4" ⟨"active", 3, []⟩ (.node .leaf "5" ⟨"active", 1, []⟩ .leaf)) "6" ⟨"active", 1, []⟩ (.node (.node .leaf "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2", "4", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5", "3", 0⟩, ⟨"§ 5", "4", 0⟩, ⟨"§ 6", "9", 0⟩, ⟨"§ 6", "12", 0⟩, ⟨"§ 6", "7", 0⟩, ⟨"§ 6", "8", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "12", 0⟩, ⟨"§ 9, stk. 3", "11", 0⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 10, stk. 1", "12", 0⟩, ⟨"§ 10, stk. 3", "12", 0⟩, ⟨"§ 10, stk. 3", "11", 0⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 2", "12", 0⟩, ⟨"§ 11, stk. 3", "11", 2⟩, ⟨"§ 12, stk. 1", "9", 0⟩, ⟨"§ 12, stk. 1", "11", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 13, stk. 2", "13", 1⟩, ⟨"§ 15, stk. 2", "15", 1⟩, ⟨"§ 16", "5", 0⟩, ⟨"§ 16", "7", 0⟩, ⟨"§ 16", "9", 3⟩, ⟨"§ 16", "10", 1⟩, ⟨"§ 16", "11", 2⟩, ⟨"§ 16", "12", 0⟩, ⟨"§ 16", "15", 1⟩, ⟨"§ 16", "4", 2⟩, ⟨"§ 16", "8", 0⟩, ⟨"§ 16", "9", 1⟩, ⟨"§ 16", "9", 2⟩, ⟨"§ 16", "10", 2⟩, ⟨"§ 16", "10", 3⟩, ⟨"§ 16", "15", 2⟩, ⟨"§ 16", "15", 3⟩, ⟨"§ 16", "13", 2⟩, ⟨"§ 16", "14", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20170058705
