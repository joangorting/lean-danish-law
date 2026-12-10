import DkLaw.Basic

namespace DkLaw.D.B20130034405
open DkLaw

def law : Law :=
  ⟨"B20130034405", "/eli/lta/2013/344", "BEKH",
   "Bekendtgørelse om frit valg af leverandør af hjemmehjælp og fritvalgsbevis efter servicelovens § 91 og om kvalitetskrav til leverandører af hjemmehjælp efter servicelovens § 83", "",
   (.node (.node (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "10" ⟨"active", 2, []⟩ .leaf) "11" ⟨"active", 3, []⟩ (.node (.node .leaf "2" ⟨"active", 1, []⟩ .leaf) "3" ⟨"active", 2, []⟩ .leaf)) "4" ⟨"active", 10, []⟩ (.node (.node (.node .leaf "5" ⟨"active", 1, []⟩ .leaf) "6" ⟨"active", 1, []⟩ .leaf) "7" ⟨"active", 1, []⟩ (.node (.node .leaf "8" ⟨"active", 1, []⟩ .leaf) "9" ⟨"active", 2, []⟩ .leaf)))⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 4, stk. 1", "4", 2⟩, ⟨"§ 4, stk. 1", "4", 3⟩, ⟨"§ 4, stk. 1", "4", 4⟩, ⟨"§ 4, stk. 1", "4", 5⟩, ⟨"§ 4, stk. 1", "4", 6⟩, ⟨"§ 4, stk. 1", "4", 7⟩, ⟨"§ 4, stk. 1", "4", 8⟩, ⟨"§ 4, stk. 8", "4", 5⟩, ⟨"§ 6", "91", 2⟩, ⟨"§ 10, stk. 2", "10", 1⟩]
def expectedIntFaults_0 : List ParaFault := [⟨"§ 6", "§ 91", "missing_para"⟩]
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20130034405
