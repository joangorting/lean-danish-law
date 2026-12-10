import DkLaw.Basic

namespace DkLaw.D.B20150088705
open DkLaw

def law : Law :=
  ⟨"B20150088705", "/eli/lta/2015/887", "BEKH",
   "Bekendtgørelse om ophævelse af bekendtgørelse om gennemførelse af Kommissionens beslutning af 20. december 2007 om en teknisk specifikation for interoperabilitet for delsystemet »infrastruktur« i det ", "",
   (.node (.node .leaf "1" ⟨"active", 1, []⟩ .leaf) "2" ⟨"active", 2, []⟩ .leaf)⟩

theorem paras_sorted : law.paras.isSorted = true := by decide +kernel

def intRefs_0 : List IntParaRef := [⟨"§ 2, stk. 2", "1", 0⟩]
def expectedIntFaults_0 : List ParaFault := []
theorem int_refs_verified_0 : checkIntParaRefs law intRefs_0 = expectedIntFaults_0 := by decide +kernel

end DkLaw.D.B20150088705
