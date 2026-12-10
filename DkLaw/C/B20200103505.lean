import DkLaw.Basic
import DkLaw.D.A20170041030
import DkLaw.D.A20180170630

namespace DkLaw.C.B20200103505
open DkLaw

def extRefs_A20170041030_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20170041030", "16", 4⟩, ⟨"§ 3, stk. 2", "A20170041030", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20170041030", "14", 2⟩, ⟨"Indledning (hjemmel)", "A20170041030", "16", 4⟩]
def expectedExtFaults_A20170041030_0 : List ParaFault := []
theorem ext_verified_A20170041030_0 : checkExtParaRefsTo DkLaw.D.A20170041030.law extRefs_A20170041030_0 = expectedExtFaults_A20170041030_0 := by decide +kernel

def extRefs_A20180170630_0 : List ExtParaRef := [⟨"§ 3, stk. 1", "A20180170630", "15", 0⟩, ⟨"§ 3, stk. 2", "A20180170630", "13", 2⟩, ⟨"Indledning (hjemmel)", "A20180170630", "3", 4⟩]
def expectedExtFaults_A20180170630_0 : List ParaFault := []
theorem ext_verified_A20180170630_0 : checkExtParaRefsTo DkLaw.D.A20180170630.law extRefs_A20180170630_0 = expectedExtFaults_A20180170630_0 := by decide +kernel

end DkLaw.C.B20200103505
