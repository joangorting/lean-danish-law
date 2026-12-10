import DkLaw.Basic
import DkLaw.D.A20110045630
import DkLaw.D.A20250001729
import DkLaw.D.A20260043229
import DkLaw.D.A20260097629

namespace DkLaw.C.B20150004405
open DkLaw

def extRefs_A20110045630_0 : List ExtParaRef := [⟨"§ 1", "A20110045630", "231", 0⟩]
def expectedExtFaults_A20110045630_0 : List ParaFault := []
theorem ext_verified_A20110045630_0 : checkExtParaRefsTo DkLaw.D.A20110045630.law extRefs_A20110045630_0 = expectedExtFaults_A20110045630_0 := by decide +kernel

def extRefs_A20250001729_0 : List ExtParaRef := [⟨"§ 2, stk. 11", "A20250001729", "4 c", 1⟩]
def expectedExtFaults_A20250001729_0 : List ParaFault := []
theorem ext_verified_A20250001729_0 : checkExtParaRefsTo DkLaw.D.A20250001729.law extRefs_A20250001729_0 = expectedExtFaults_A20250001729_0 := by decide +kernel

def extRefs_A20260043229_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20260043229", "371", 0⟩]
def expectedExtFaults_A20260043229_0 : List ParaFault := []
theorem ext_verified_A20260043229_0 : checkExtParaRefsTo DkLaw.D.A20260043229.law extRefs_A20260043229_0 = expectedExtFaults_A20260043229_0 := by decide +kernel

def extRefs_A20260097629_0 : List ExtParaRef := [⟨"§ 2, stk. 10", "A20260097629", "23 b", 1⟩]
def expectedExtFaults_A20260097629_0 : List ParaFault := []
theorem ext_verified_A20260097629_0 : checkExtParaRefsTo DkLaw.D.A20260097629.law extRefs_A20260097629_0 = expectedExtFaults_A20260097629_0 := by decide +kernel

end DkLaw.C.B20150004405
