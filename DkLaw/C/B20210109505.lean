import DkLaw.Basic
import DkLaw.D.A20200113129
import DkLaw.D.A20230105029

namespace DkLaw.C.B20210109505
open DkLaw

def extRefs_A20200113129_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20200113129", "11", 4⟩, ⟨"Indledning (hjemmel)", "A20200113129", "26", 3⟩]
def expectedExtFaults_A20200113129_0 : List ParaFault := []
theorem ext_verified_A20200113129_0 : checkExtParaRefsTo DkLaw.D.A20200113129.law extRefs_A20200113129_0 = expectedExtFaults_A20200113129_0 := by decide +kernel

def extRefs_A20230105029_0 : List ExtParaRef := [⟨"Indledning (hjemmel)", "A20230105029", "6", 1⟩, ⟨"Indledning (hjemmel)", "A20230105029", "24", 2⟩]
def expectedExtFaults_A20230105029_0 : List ParaFault := []
theorem ext_verified_A20230105029_0 : checkExtParaRefsTo DkLaw.D.A20230105029.law extRefs_A20230105029_0 = expectedExtFaults_A20230105029_0 := by decide +kernel

end DkLaw.C.B20210109505
