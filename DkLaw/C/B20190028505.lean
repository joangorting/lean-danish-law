import DkLaw.Basic
import DkLaw.D.A20190076629
import DkLaw.D.A20190077329
import DkLaw.D.A20260066329

namespace DkLaw.C.B20190028505
open DkLaw

def extRefs_A20190076629_0 : List ExtParaRef := [⟨"§ 14, stk. 4", "A20190076629", "39", 0⟩]
def expectedExtFaults_A20190076629_0 : List ParaFault := []
theorem ext_verified_A20190076629_0 : checkExtParaRefsTo DkLaw.D.A20190076629.law extRefs_A20190076629_0 = expectedExtFaults_A20190076629_0 := by decide +kernel

def extRefs_A20190077329_0 : List ExtParaRef := [⟨"§ 4", "A20190077329", "14", 1⟩, ⟨"§ 10", "A20190077329", "19", 1⟩, ⟨"§ 11", "A20190077329", "19", 2⟩, ⟨"Indledning (hjemmel)", "A20190077329", "21", 2⟩]
def expectedExtFaults_A20190077329_0 : List ParaFault := []
theorem ext_verified_A20190077329_0 : checkExtParaRefsTo DkLaw.D.A20190077329.law extRefs_A20190077329_0 = expectedExtFaults_A20190077329_0 := by decide +kernel

def extRefs_A20260066329_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260066329", "58 a", 4⟩]
def expectedExtFaults_A20260066329_0 : List ParaFault := []
theorem ext_verified_A20260066329_0 : checkExtParaRefsTo DkLaw.D.A20260066329.law extRefs_A20260066329_0 = expectedExtFaults_A20260066329_0 := by decide +kernel

end DkLaw.C.B20190028505
