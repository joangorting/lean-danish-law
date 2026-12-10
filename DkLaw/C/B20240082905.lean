import DkLaw.Basic
import DkLaw.D.A20130160430
import DkLaw.D.A20200135029
import DkLaw.D.A20230109329

namespace DkLaw.C.B20240082905
open DkLaw

def extRefs_A20130160430_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20130160430", "1", 0⟩]
def expectedExtFaults_A20130160430_0 : List ParaFault := []
theorem ext_verified_A20130160430_0 : checkExtParaRefsTo DkLaw.D.A20130160430.law extRefs_A20130160430_0 = expectedExtFaults_A20130160430_0 := by decide +kernel

def extRefs_A20200135029_0 : List ExtParaRef := [⟨"§ 4, stk. 3", "A20200135029", "43", 0⟩, ⟨"§ 4, stk. 3", "A20200135029", "43 a", 0⟩, ⟨"§ 6", "A20200135029", "85 a", 2⟩, ⟨"Indledning (hjemmel)", "A20200135029", "11 a", 0⟩, ⟨"Indledning (hjemmel)", "A20200135029", "92 a", 0⟩]
def expectedExtFaults_A20200135029_0 : List ParaFault := []
theorem ext_verified_A20200135029_0 : checkExtParaRefsTo DkLaw.D.A20200135029.law extRefs_A20200135029_0 = expectedExtFaults_A20200135029_0 := by decide +kernel

def extRefs_A20230109329_0 : List ExtParaRef := [⟨"§ 7, stk. 1", "A20230109329", "50", 0⟩]
def expectedExtFaults_A20230109329_0 : List ParaFault := []
theorem ext_verified_A20230109329_0 : checkExtParaRefsTo DkLaw.D.A20230109329.law extRefs_A20230109329_0 = expectedExtFaults_A20230109329_0 := by decide +kernel

end DkLaw.C.B20240082905
