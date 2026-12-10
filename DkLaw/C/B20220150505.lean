import DkLaw.Basic
import DkLaw.D.A20160171530
import DkLaw.D.A20170001929
import DkLaw.D.A20230020529

namespace DkLaw.C.B20220150505
open DkLaw

def extRefs_A20160171530_0 : List ExtParaRef := [⟨"§ 26, stk. 1", "A20160171530", "3", 1⟩]
def expectedExtFaults_A20160171530_0 : List ParaFault := []
theorem ext_verified_A20160171530_0 : checkExtParaRefsTo DkLaw.D.A20160171530.law extRefs_A20160171530_0 = expectedExtFaults_A20160171530_0 := by decide +kernel

def extRefs_A20170001929_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20170001929", "2", 1⟩, ⟨"Indledning (hjemmel)", "A20170001929", "2", 2⟩, ⟨"Indledning (hjemmel)", "A20170001929", "2", 3⟩, ⟨"Indledning (hjemmel)", "A20170001929", "4", 2⟩, ⟨"Indledning (hjemmel)", "A20170001929", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20170001929", "6", 2⟩, ⟨"Indledning (hjemmel)", "A20170001929", "9", 4⟩]
def expectedExtFaults_A20170001929_0 : List ParaFault := []
theorem ext_verified_A20170001929_0 : checkExtParaRefsTo DkLaw.D.A20170001929.law extRefs_A20170001929_0 = expectedExtFaults_A20170001929_0 := by decide +kernel

def extRefs_A20230020529_0 : List ExtParaRef := [⟨"§ 2", "A20230020529", "16", 0⟩, ⟨"§ 2", "A20230020529", "14", 0⟩, ⟨"§ 4", "A20230020529", "16", 0⟩, ⟨"§ 4", "A20230020529", "14", 0⟩]
def expectedExtFaults_A20230020529_0 : List ParaFault := []
theorem ext_verified_A20230020529_0 : checkExtParaRefsTo DkLaw.D.A20230020529.law extRefs_A20230020529_0 = expectedExtFaults_A20230020529_0 := by decide +kernel

end DkLaw.C.B20220150505
