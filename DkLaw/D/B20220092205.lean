import DkLaw.Basic

namespace DkLaw.D.B20220092205
open DkLaw

def law : Law :=
  ⟨"B20220092205", "/eli/lta/2022/922", "BEKH",
   "Bekendtgørelse for Færøerne om registrering af, underretning om og tilsyn med offentlige og private behandlingssteder m.v.", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 3, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 2, []⟩ .leaf) "13" ⟨"active", 1, []⟩ .leaf)) "14" ⟨"active", 2, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 1, []⟩ .leaf) "16" ⟨"active", 1, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node (.node .leaf "18" ⟨"active", 2, []⟩ .leaf) "19" ⟨"active", 1, []⟩ .leaf))) "2" ⟨"active", 6, []⟩ (.node (.node (.node (.node .leaf "20" ⟨"active", 1, []⟩ .leaf) "21" ⟨"active", 2, []⟩ .leaf) "22" ⟨"active", 3, []⟩ (.node (.node .leaf "23" ⟨"active", 3, []⟩ .leaf) "3" ⟨"active", 1, []⟩ .leaf)) "4" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 4, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 2, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 2, stk. 1", "3", 0⟩, ⟨"§ 2, stk. 5", "2", 1⟩, ⟨"§ 2, stk. 6", "1", 2⟩, ⟨"§ 2, stk. 6", "11", 1⟩, ⟨"§ 2, stk. 6", "4", 0⟩, ⟨"§ 3", "2", 1⟩, ⟨"§ 4, stk. 1", "1", 2⟩, ⟨"§ 4, stk. 1", "11", 1⟩, ⟨"§ 4, stk. 1", "12", 2⟩, ⟨"§ 4, stk. 1", "5", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 1⟩, ⟨"§ 5, stk. 1", "4", 0⟩, ⟨"§ 5, stk. 2", "4", 0⟩, ⟨"§ 5, stk. 2", "5", 1⟩, ⟨"§ 5, stk. 3", "4", 1⟩, ⟨"§ 5, stk. 3", "5", 1⟩, ⟨"§ 5, stk. 4", "5", 1⟩, ⟨"§ 6", "2", 1⟩, ⟨"§ 6", "10", 0⟩, ⟨"§ 6", "12", 1⟩, ⟨"§ 6", "14", 1⟩, ⟨"§ 8, stk. 1", "6", 0⟩, ⟨"§ 8, stk. 1", "5", 1⟩, ⟨"§ 9, stk. 1", "4", 1⟩, ⟨"§ 9, stk. 2", "4", 1⟩, ⟨"§ 9, stk. 2", "5", 2⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 10, stk. 1", "1", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩, ⟨"§ 11, stk. 1", "1", 2⟩, ⟨"§ 11, stk. 1", "12", 0⟩, ⟨"§ 11, stk. 2", "10", 0⟩, ⟨"§ 12, stk. 1", "11", 2⟩, ⟨"§ 12, stk. 2", "11", 1⟩, ⟨"§ 13", "11", 2⟩, ⟨"§ 13", "11", 3⟩, ⟨"§ 13", "12", 1⟩, ⟨"§ 14, stk. 1", "11", 2⟩, ⟨"§ 14, stk. 1", "11", 3⟩, ⟨"§ 14, stk. 1", "12", 1⟩, ⟨"§ 14, stk. 2", "11", 1⟩, ⟨"§ 15", "1", 2⟩, ⟨"§ 15", "11", 2⟩, ⟨"§ 15", "12", 1⟩, ⟨"§ 16", "14", 1⟩, ⟨"§ 16", "135", 0⟩, ⟨"§ 18, stk. 1", "1", 1⟩, ⟨"§ 18, stk. 1", "5", 2⟩, ⟨"§ 18, stk. 2", "18", 1⟩, ⟨"§ 20", "19", 0⟩, ⟨"§ 21, stk. 2", "20", 0⟩, ⟨"§ 21, stk. 2", "21", 1⟩, ⟨"§ 22, stk. 2", "21", 0⟩, ⟨"§ 22, stk. 3", "22", 1⟩, ⟨"§ 22, stk. 3", "22", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 16", "§ 135", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20220092205
