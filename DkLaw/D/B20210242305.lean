import DkLaw.Basic

namespace DkLaw.D.B20210242305
open DkLaw

def law : Law :=
  ⟨"B20210242305", "/eli/lta/2021/2423", "BEKH",
   "Bekendtgørelse om midlertidig kompensation til særligt nødlidende kulturinstitutioner m.v. der modtager driftstilskud m.v. fra Kulturministeriet eller visse driftslignende tilskud fra Børne- og Underv", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 6, []⟩ .leaf) "10" ⟨"active", 1, []⟩ (.node .leaf "11" ⟨"active", 2, []⟩ .leaf)) "12" ⟨"active", 4, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 21, []⟩ .leaf)) "4" ⟨"active", 4, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 2, []⟩ .leaf) "6" ⟨"active", 8, []⟩ .leaf) "7" ⟨"active", 3, []⟩ (.node (.node .leaf "8" ⟨"active", 4, []⟩ .leaf) "9" ⟨"active", 7, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 1, stk. 1", "1", 2⟩, ⟨"§ 1, stk. 2", "3", 0⟩, ⟨"§ 1, stk. 2", "1", 1⟩, ⟨"§ 1, stk. 3", "1", 2⟩, ⟨"§ 1, stk. 4", "20", 0⟩, ⟨"§ 1, stk. 5", "21", 0⟩, ⟨"§ 2", "3", 4⟩, ⟨"§ 2", "3", 5⟩, ⟨"§ 2", "3", 6⟩, ⟨"§ 2", "3", 7⟩, ⟨"§ 2", "3", 8⟩, ⟨"§ 2", "3", 9⟩, ⟨"§ 2", "3", 10⟩, ⟨"§ 2", "3", 11⟩, ⟨"§ 2", "1", 5⟩, ⟨"§ 3, stk. 1", "3", 3⟩, ⟨"§ 3, stk. 3", "3", 2⟩, ⟨"§ 3, stk. 10", "2", 0⟩, ⟨"§ 3, stk. 12", "3", 14⟩, ⟨"§ 3, stk. 12", "3", 15⟩, ⟨"§ 3, stk. 13", "3", 4⟩, ⟨"§ 3, stk. 13", "2", 0⟩, ⟨"§ 3, stk. 13", "3", 12⟩, ⟨"§ 3, stk. 13", "3", 14⟩, ⟨"§ 3, stk. 13", "3", 15⟩, ⟨"§ 3, stk. 14", "3", 12⟩, ⟨"§ 3, stk. 14", "3", 13⟩, ⟨"§ 3, stk. 15", "3", 12⟩, ⟨"§ 3, stk. 15", "3", 13⟩, ⟨"§ 3, stk. 16", "2", 0⟩, ⟨"§ 3, stk. 17", "3", 16⟩, ⟨"§ 3, stk. 19", "3", 16⟩, ⟨"§ 3, stk. 21", "3", 10⟩, ⟨"§ 3, stk. 21", "3", 11⟩, ⟨"§ 4, stk. 2", "4", 1⟩, ⟨"§ 4, stk. 3", "4", 1⟩, ⟨"§ 4, stk. 4", "4", 1⟩, ⟨"§ 5, stk. 1", "3", 12⟩, ⟨"§ 5, stk. 1", "3", 13⟩, ⟨"§ 5, stk. 1", "3", 14⟩, ⟨"§ 5, stk. 1", "3", 15⟩, ⟨"§ 5, stk. 2", "3", 16⟩, ⟨"§ 5, stk. 2", "3", 17⟩, ⟨"§ 5, stk. 2", "3", 18⟩, ⟨"§ 5, stk. 2", "3", 19⟩, ⟨"§ 6, stk. 3", "3", 0⟩, ⟨"§ 6, stk. 4", "3", 0⟩, ⟨"§ 6, stk. 8", "6", 7⟩, ⟨"§ 7, stk. 1", "3", 0⟩, ⟨"§ 8, stk. 1", "1", 2⟩, ⟨"§ 8, stk. 3", "3", 12⟩, ⟨"§ 8, stk. 3", "3", 13⟩, ⟨"§ 8, stk. 3", "3", 14⟩, ⟨"§ 8, stk. 3", "3", 15⟩, ⟨"§ 8, stk. 3", "3", 3⟩, ⟨"§ 9, stk. 3", "9", 2⟩, ⟨"§ 9, stk. 4", "9", 3⟩, ⟨"§ 9, stk. 5", "8", 2⟩, ⟨"§ 9, stk. 5", "8", 3⟩, ⟨"§ 9, stk. 5", "10", 0⟩, ⟨"§ 9, stk. 7", "9", 1⟩, ⟨"§ 10", "8", 0⟩, ⟨"§ 10", "9", 1⟩, ⟨"§ 10", "10", 3⟩, ⟨"§ 12, stk. 2", "1", 1⟩, ⟨"§ 12, stk. 2", "1", 2⟩, ⟨"§ 12, stk. 2", "1", 3⟩, ⟨"§ 12, stk. 2", "3", 1⟩, ⟨"§ 12, stk. 2", "3", 2⟩, ⟨"§ 12, stk. 2", "3", 3⟩, ⟨"§ 12, stk. 2", "4", 2⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 1, stk. 4", "§ 20", "missing_para"⟩, ⟨"§ 1, stk. 5", "§ 21", "missing_para"⟩, ⟨"§ 10", "§ 10, stk. 3", "stk_out_of_range"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20210242305
