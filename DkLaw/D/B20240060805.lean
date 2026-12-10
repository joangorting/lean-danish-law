import DkLaw.Basic

namespace DkLaw.D.B20240060805
open DkLaw

def law : Law :=
  ⟨"B20240060805", "/eli/lta/2024/608", "BEKH",
   "Bekendtgørelse om døgnophold i tilbud i Danmark som led i gennemførelsen af en varetægtsfængsling eller fuldbyrdelsen af en dom afsagt af Retten på Færøerne, eller af Østre Landsret eller Højesteret, ", "",
   (.node (.node (.node (.node (.node .leaf "1" ⟨"active", 2, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "12" ⟨"active", 4, []⟩ .leaf) "13" ⟨"active", 6, []⟩ .leaf)) "14" ⟨"active", 1, []⟩ (.node (.node (.node .leaf "15" ⟨"active", 4, []⟩ .leaf) "16" ⟨"active", 5, []⟩ .leaf) "17" ⟨"active", 2, []⟩ (.node .leaf "18" ⟨"active", 1, []⟩ .leaf))) "19" ⟨"active", 1, []⟩ (.node (.node (.node (.node .leaf "2" ⟨"active", 2, []⟩ .leaf) "20" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ (.node .leaf "4" ⟨"active", 4, []⟩ .leaf)) "5" ⟨"active", 3, []⟩ (.node (.node (.node .leaf "6" ⟨"active", 2, []⟩ .leaf) "7" ⟨"active", 1, []⟩ .leaf) "8" ⟨"active", 1, []⟩ (.node .leaf "9" ⟨"active", 4, []⟩ .leaf))))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 3, stk. 1", "4", 0⟩, ⟨"§ 3, stk. 1", "15", 2⟩, ⟨"§ 4, stk. 1", "15", 3⟩, ⟨"§ 4, stk. 2", "5", 0⟩, ⟨"§ 4, stk. 2", "6", 0⟩, ⟨"§ 4, stk. 2", "7", 0⟩, ⟨"§ 4, stk. 2", "9", 0⟩, ⟨"§ 4, stk. 2", "13", 0⟩, ⟨"§ 4, stk. 2", "14", 0⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "5", 0⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "15", 0⟩, ⟨"§ 6, stk. 2", "6", 1⟩, ⟨"§ 8", "6", 0⟩, ⟨"§ 8", "7", 0⟩, ⟨"§ 9, stk. 2", "9", 1⟩, ⟨"§ 9, stk. 3", "6", 0⟩, ⟨"§ 9, stk. 3", "7", 0⟩, ⟨"§ 9, stk. 3", "9", 1⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "4", 0⟩, ⟨"§ 9, stk. 4", "9", 1⟩, ⟨"§ 9, stk. 4", "9", 2⟩, ⟨"§ 10, stk. 1", "4", 0⟩, ⟨"§ 11, stk. 1", "5", 0⟩, ⟨"§ 11, stk. 2", "11", 1⟩, ⟨"§ 11, stk. 3", "4", 0⟩, ⟨"§ 12, stk. 2", "11", 0⟩, ⟨"§ 12, stk. 2", "12", 1⟩, ⟨"§ 12, stk. 3", "11", 0⟩, ⟨"§ 12, stk. 3", "12", 1⟩, ⟨"§ 12, stk. 4", "4", 0⟩, ⟨"§ 12, stk. 4", "12", 1⟩, ⟨"§ 13, stk. 2", "5", 0⟩, ⟨"§ 13, stk. 4", "11", 3⟩, ⟨"§ 13, stk. 5", "12", 0⟩, ⟨"§ 14", "4", 0⟩, ⟨"§ 15, stk. 3", "4", 0⟩, ⟨"§ 15, stk. 3", "15", 1⟩, ⟨"§ 15, stk. 4", "16", 4⟩, ⟨"§ 16, stk. 1", "15", 1⟩, ⟨"§ 16, stk. 1", "4", 0⟩, ⟨"§ 16, stk. 3", "4", 0⟩, ⟨"§ 16, stk. 5", "5", 0⟩, ⟨"§ 16, stk. 5", "14", 0⟩, ⟨"§ 17, stk. 2", "4", 0⟩, ⟨"§ 20", "4", 0⟩, ⟨"§ 20", "12", 1⟩, ⟨"§ 20", "16", 2⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20240060805
