import DkLaw.Basic
import DkLaw.D.A20190077329
import DkLaw.D.A20230107429
import DkLaw.D.A20260066329
import DkLaw.D.A20260066929

namespace DkLaw.C.B20260097705
open DkLaw

def extRefs_A20190077329_0 : List ExtParaRef := [⟨"§ 3", "A20190077329", "17 a", 1⟩, ⟨"§ 3", "A20190077329", "17 a", 4⟩, ⟨"Indledning (hjemmel)", "A20190077329", "17 a", 1⟩]
def expectedExtFaults_A20190077329_0 : List ParaFault := []
theorem ext_verified_A20190077329_0 : checkExtParaRefsTo DkLaw.D.A20190077329.law extRefs_A20190077329_0 = expectedExtFaults_A20190077329_0 := by decide +kernel

def extRefs_A20230107429_0 : List ExtParaRef := [⟨"§ 4", "A20230107429", "25 a", 1⟩, ⟨"Indledning (hjemmel)", "A20230107429", "25 a", 1⟩]
def expectedExtFaults_A20230107429_0 : List ParaFault := []
theorem ext_verified_A20230107429_0 : checkExtParaRefsTo DkLaw.D.A20230107429.law extRefs_A20230107429_0 = expectedExtFaults_A20230107429_0 := by decide +kernel

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"§ 2, stk. 1", "A20260066329", "39", 1⟩, ⟨"§ 2, stk. 1", "A20260066329", "39", 2⟩, ⟨"§ 2, stk. 2", "A20260066329", "39", 1⟩, ⟨"§ 2, stk. 2", "A20260066329", "39", 2⟩, ⟨"Indledning (hjemmel)", "A20260066329", "13", 4⟩, ⟨"Indledning (hjemmel)", "A20260066329", "39", 1⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

def extRefs_A20260066929_0 : List ExtParaRef := [⟨"§ 5", "A20260066929", "15 c", 0⟩, ⟨"Indledning (hjemmel)", "A20260066929", "15 c", 0⟩]
def expectedExtFaults_A20260066929_0 : List ParaFault := []
theorem ext_verified_A20260066929_0 : checkExtParaRefsTo DkLaw.D.A20260066929.law extRefs_A20260066929_0 = expectedExtFaults_A20260066929_0 := by decide +kernel

end DkLaw.C.B20260097705
